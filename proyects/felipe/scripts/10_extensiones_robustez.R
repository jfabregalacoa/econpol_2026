# Extensiones y robustez: ¿cuándo pesa más el motivo electoral? ¿resisten H1, H2 y H3 otras especificaciones?
#
# Uso (desde proyects/felipe/):
#   Rscript scripts/10_extensiones_robustez.R
#
# Entradas: datos/panel_comuna_anio.csv, datos/bip_ep_panel_comuna_anio.csv, datos/bip_todas_panel_comuna_anio.csv,
#           datos/bip_robustez_panel_comuna_anio.csv
# Salidas:  datos/extensiones_resultados.csv, datos/h1_robustez.csv, datos/eventos_obras.csv,
#           datos/complementariedad.csv,
#           figs/fig4_eventos_obras.png
#
# Mismo diseño que los scripts 08 y 09: G = alcalde impedido de repostular en 2024; post = 2022-2024;
# antes = 2017-2020; efectos fijos de comuna y año; errores agrupados por comuna. Las obras se fechan en su
# año de decisión (año presupuestario - 1).
#
#   A. Seguridad electoral: el modelo predice que el motivo electoral pesa menos cuanto más seguro está el
#      alcalde. Se mide con el margen de victoria de 2021 (estandarizado).
#   B. Visibilidad: en una comuna chica, una misma obra la ve una fracción mayor de los votantes. Se mide con
#      el logaritmo de la población de 2020 (estandarizado; más población = menos visibilidad por votante).
#   C. Calendario: lo decidido en el año de la elección ya no alcanza a inaugurarse antes de votar.
#   D. Placebo: estudios y diagnósticos, que no se inauguran ni dejan mantención.
#   E. Robustez: sin 2020 (la ley es de julio de 2020), sin vehículos ni equipos, y descomposición de la
#      mantención por m².
#   F. Complementariedad: ¿la relación entre inaugurar y mantener es más débil cuando el alcalde está impedido?

suppressMessages({library(dplyr); library(readr); library(tidyr); library(fixest); library(ggplot2)})
setFixest_nthreads(2); setFixest_notes(FALSE)

p <- read_csv("datos/panel_comuna_anio.csv", col_types = cols(cut = "c"), show_col_types = FALSE)
z <- function(x) (x - mean(x, na.rm = TRUE)) / sd(x, na.rm = TRUE)
rasgos <- p %>% filter(anio == 2022) %>%
  transmute(cut, G = as.integer(G_impedido_2024), margen = z(margen_eleccion)) %>%
  left_join(p %>% filter(anio == 2020) %>% transmute(cut, lpob = z(log(poblacion))), by = "cut")

fila <- function(m, termino, ...) {
  orden <- function(s) sapply(strsplit(s, ":"), function(v) paste(sort(v), collapse = ":"))  # fixest reordena las interacciones
  ct <- coeftable(m); i <- match(orden(termino), orden(rownames(ct)))
  if (is.na(i)) stop("No está el término ", termino, "; hay: ", paste(rownames(ct), collapse = ", "))
  tibble(..., termino, coef = ct[i, 1], ee = ct[i, 2], p = ct[i, 4],
         ic_inf = coef - 1.96 * ee, ic_sup = coef + 1.96 * ee, n = nobs(m))
}

# 1. Obras ------------------------------------------------------------------------------------------------
cargar <- function(f) read_csv(f, col_types = cols(cut = "c"), show_col_types = FALSE) %>%
  mutate(decision = anio - 1) %>% inner_join(rasgos, by = "cut") %>%
  mutate(post = as.integer(decision >= 2022), inaugurables = n_nueva + n_mejoramiento)
alargar <- function(b) b %>%
  select(cut, decision, G, post, margen, lpob, nueva = n_nueva, mejoramiento = n_mejoramiento) %>%
  pivot_longer(c(nueva, mejoramiento), names_to = "tipo", values_to = "n") %>%
  mutate(nv = as.integer(tipo == "nueva"))

muestras <- c("Espacio público" = "datos/bip_ep_panel_comuna_anio.csv",
              "Todas las obras" = "datos/bip_todas_panel_comuna_anio.csv")
res <- list(); eventos <- list()
for (s in names(muestras)) {
  todo <- cargar(muestras[[s]])
  b <- filter(todo, decision %in% c(2017:2020, 2022:2024)); l <- alargar(b)
  add <- function(m, t, prueba) res[[length(res) + 1]] <<- fila(m, t, muestra = s, prueba = prueba)

  # A y B. Heterogeneidad (cantidad y composición)
  for (v in c("margen", "lpob")) {
    b$X <- b[[v]]; l$X <- l[[v]]
    m <- fepois(inaugurables ~ G:post + post:X + G:post:X | cut + decision, b, cluster = ~cut)
    add(m, "G:post:X", paste0("Cantidad × ", v))
    m <- fepois(n ~ nv:post + nv:G + nv:X + nv:G:post + nv:post:X + nv:G:X + nv:G:post:X |
                  cut^decision + tipo^decision, l, cluster = ~cut)
    add(m, "nv:G:post:X", paste0("Composición × ", v))
  }
  # C. Calendario: decisiones que alcanzan a inaugurarse (2022-2023) frente al año de la elección (2024)
  b <- mutate(b, util = as.integer(decision %in% 2022:2023), tarde = as.integer(decision == 2024))
  m <- fepois(inaugurables ~ G:util + G:tarde | cut + decision, b, cluster = ~cut)
  add(m, "G:util", "Decisiones 2022-2023"); add(m, "G:tarde", "Decisiones 2024 (año electoral)")
  V <- vcov(m); d <- coef(m)[["G:util"]] - coef(m)[["G:tarde"]]
  se <- sqrt(V["G:util", "G:util"] + V["G:tarde", "G:tarde"] - 2 * V["G:util", "G:tarde"])
  res[[length(res) + 1]] <- tibble(muestra = s, prueba = "Diferencia de calendario", termino = "util - tarde",
    coef = d, ee = se, p = 2 * pnorm(-abs(d / se)), ic_inf = d - 1.96 * se, ic_sup = d + 1.96 * se, n = nobs(m))
  # E. Sin 2020
  add(fepois(inaugurables ~ G:post | cut + decision, filter(b, decision != 2020), cluster = ~cut), "G:post", "Cantidad, sin 2020")
  add(fepois(n ~ nv:G:post + nv:post + nv:G | cut^decision + tipo^decision, filter(l, decision != 2020), cluster = ~cut),
      "nv:G:post", "Composición, sin 2020")

  # Estudio de eventos, decisiones 2013-2024 (2020 = referencia)
  bb <- filter(todo, decision %in% c(2013:2020, 2022:2024)); ll <- alargar(bb) %>% mutate(Gnv = G * nv)
  evs <- list("Cantidad de obras inaugurables" = fepois(inaugurables ~ i(decision, G, ref = 2020) | cut + decision, bb, cluster = ~cut),
              "Proporción de obra nueva" = fepois(n ~ i(decision, Gnv, ref = 2020) + Gnv | cut^decision + tipo^decision, ll, cluster = ~cut))
  for (k in names(evs)) {
    ct <- coeftable(evs[[k]]); r <- grep("^decision::", rownames(ct))
    w <- wald(evs[[k]], keep = "decision::201[3-9]", print = FALSE)$p
    eventos[[paste(s, k)]] <- tibble(muestra = s, resultado = k, anio = as.integer(sub("decision::(\\d+):.*", "\\1", rownames(ct)[r])),
                                     coef = ct[r, 1], ee = ct[r, 2], p_previas = w) %>%
      bind_rows(tibble(muestra = s, resultado = k, anio = 2020L, coef = 0, ee = 0, p_previas = w))
  }
}
# D y E. Estudios (placebo) y obras sin vehículos ni equipos
b <- cargar("datos/bip_robustez_panel_comuna_anio.csv") %>% filter(decision %in% c(2017:2020, 2022:2024)); l <- alargar(b)
sv <- function(m, t, prueba) res[[length(res) + 1]] <<- fila(m, t, muestra = "Sin vehículos", prueba = prueba)
sv(fepois(n_estudio ~ G:post | cut + decision, b, cluster = ~cut), "G:post", "Placebo: estudios")
sv(fepois(inaugurables ~ G:post | cut + decision, b, cluster = ~cut), "G:post", "Cantidad")
sv(fepois(n ~ nv:G:post + nv:post + nv:G | cut^decision + tipo^decision, l, cluster = ~cut), "nv:G:post", "Composición")
cat("Estudios en la ventana:", sum(b$n_estudio), "; vehículos y equipos excluidos:", sum(b$n_vehiculos), "\n")

res <- bind_rows(res); eventos <- bind_rows(eventos) %>% arrange(muestra, resultado, anio)
write_csv(res, "datos/extensiones_resultados.csv"); write_csv(eventos, "datos/eventos_obras.csv")
print(as.data.frame(mutate(res, across(where(is.numeric), ~ round(.x, 3)))))
cat("\nTendencias previas (p conjunto):\n"); print(as.data.frame(distinct(eventos, muestra, resultado, p_previas)))

# 2. Mantención ---------------------------------------------------------------------------------------------
dd <- p %>% filter(anio %in% c(2017:2020, 2022:2024)) %>% inner_join(rasgos, by = "cut") %>%
  mutate(post = as.integer(anio >= 2022), y = if_else(mantencion_por_m2 > 0, log(mantencion_por_m2), NA_real_))
siempre <- dd %>% group_by(cut) %>% summarise(ok = all(!is.na(y))) %>% filter(ok) %>% pull(cut)
ds <- dd %>% filter(cut %in% siempre) %>%
  mutate(lgasto = log(gasto_mantencion_jardines_miles), lm2 = log(areas_verdes_mantencion_m2)) %>%
  group_by(anio) %>% mutate(yw = pmin(pmax(y, quantile(y, .05)), quantile(y, .95))) %>% ungroup()
cat("\nComunas que contratan siempre:", length(siempre), " impedidas:", n_distinct(ds$cut[ds$G == 1]), "\n")
f <- function(formula, datos, t, prueba) fila(feols(formula, datos, cluster = ~cut), t, prueba = prueba)
h1 <- bind_rows(
  f(y ~ G:post | cut + anio, ds, "G:post", "Principal: log $/m²"),
  f(lgasto ~ G:post | cut + anio, ds, "G:post", "Solo gasto (log $)"),
  f(lm2 ~ G:post | cut + anio, ds, "G:post", "Solo superficie (log m²)"),
  f(yw ~ G:post | cut + anio, ds, "G:post", "Extremos acotados (5%-95%)"),
  f(y ~ G:post | cut + anio, filter(ds, anio != 2020), "G:post", "Sin 2020"),
  f(y ~ G:post + post:margen + G:post:margen | cut + anio, ds, "G:post:margen", "Interacción con margen"),
  f(y ~ post:margen | cut + anio, filter(ds, G == 0), "post:margen", "Margen, solo quienes pueden repostular"))
write_csv(h1, "datos/h1_robustez.csv"); print(as.data.frame(mutate(h1, across(where(is.numeric), ~ round(.x, 3)))))

# F. Complementariedad: asociación, dentro de cada comuna, entre obras decididas y mantención del mismo año.
# x = log(1 + obras). El término G:post:x compara esa asociación entre impedidos y el resto. No es causal: ambas
# decisiones se toman juntas. Como solo hay 30 comunas impedidas, se agrega un valor p por permutación, que
# reasigna al azar qué comunas están impedidas.
set.seed(2026)
obras_x <- function(f) read_csv(f, col_types = cols(cut = "c"), show_col_types = FALSE) %>%
  transmute(cut, anio = anio - 1, x = log1p(n_nueva + n_mejoramiento))
comp <- bind_rows(lapply(names(muestras), function(s) {
  dx <- ds %>% select(cut, anio, y, G, post) %>% left_join(obras_x(muestras[[s]]), by = c("cut", "anio"))
  est <- function(d) feols(y ~ x + x:G + x:post + G:post + x:G:post | cut + anio, d, cluster = ~cut)
  m <- est(dx); b <- coef(m); V <- vcov(m); k <- names(b)
  lin <- function(que, w) { e <- sum(w * b); se <- sqrt(drop(t(w) %*% V %*% w))
    tibble(muestra = s, que, coef = e, ee = se, p = 2 * pt(-abs(e / se), length(unique(dx$cut)) - 1), n = nobs(m)) }
  tri <- k == "x:G:post"; if (sum(tri) != 1) stop(paste(k, collapse = " "))
  g <- dx %>% distinct(cut, G)
  perm <- replicate(499, { h <- setNames(sample(g$G), g$cut); dx$G <- h[dx$cut]
    ct <- coeftable(feols(y ~ x + x:G + x:post + G:post + x:G:post | cut + anio, dx, cluster = ~cut)); ct["x:G:post", 3] })
  t0 <- coeftable(m)["x:G:post", 3]
  bind_rows(lin("Puede repostular, 2022-2024", as.numeric(k %in% c("x", "x:post"))),
            lin("Impedido, 2022-2024", rep(1, length(k)) * (k != "G:post")),
            lin("Cambio relativo de los impedidos", as.numeric(tri)) %>% mutate(p_perm = (1 + sum(abs(perm) >= abs(t0))) / 500))
}))
write_csv(comp, "datos/complementariedad.csv"); print(as.data.frame(mutate(comp, across(where(is.numeric), ~ round(.x, 3)))))

# 3. Figura 4 -------------------------------------------------------------------------------------------------
g <- eventos %>% filter(muestra == "Todas las obras") %>%
  ggplot(aes(anio, coef)) +
  annotate("rect", xmin = 2021.5, xmax = 2024.5, ymin = -Inf, ymax = Inf, fill = "#f1efe8") +
  geom_hline(yintercept = 0, colour = "#a9a8a1", linewidth = 0.3) +
  geom_errorbar(aes(ymin = coef - 1.96 * ee, ymax = coef + 1.96 * ee), width = 0, colour = "#2a78d6", linewidth = 0.5) +
  geom_point(colour = "#2a78d6", size = 1.6) + facet_wrap(~resultado) +
  scale_x_continuous(breaks = seq(2014, 2024, 2)) +
  labs(x = "Año de decisión", y = "Impedidos − resto (log, ref. 2020)") + theme_minimal(base_size = 9) +
  theme(panel.grid.minor = element_blank(), panel.grid.major.x = element_blank(), panel.spacing = unit(14, "pt"),
        panel.grid.major.y = element_line(colour = "#e1e0d9", linewidth = 0.3), strip.text = element_text(face = "bold", hjust = 0))
ggsave("figs/fig4_eventos_obras.png", g, width = 6.4, height = 2.9, dpi = 300, bg = "white")
