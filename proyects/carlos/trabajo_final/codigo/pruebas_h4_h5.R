# Trabajo final, Economía Política Formal 2026
# Pruebas de H4 y H5 sin estimar ideología (sin escala), desde 2006.
# Correr desde la raíz del repositorio:
#   Rscript trabajo_final/codigo/pruebas_h4_h5.R
#
# H4 (Resultados 1, 3 y 4): los nombrados por el Presidente votan más
#    lejos del centro del Tribunal que el resto. Medida sin escala: votar
#    contra la mayoría del fallo (disidencia). Se compara con los
#    nombrados por la Corte Suprema, con efectos de año:
#       disiente_if = a + b_E * Ejecutivo_i + b_L * Legislativo_i + año + e
#
# H5 (Resultados 7 y 8): la reputación solo cambia el voto cuando el
#    ministro y su sector discrepan, y pesa más al final del mandato.
#    Muestra: fallos en que la mayoría de los nombrados por la derecha y la
#    de los nombrados por la izquierda votan distinto. Resultado: votar con
#    la mayoría del propio lado (sin contar al ministro). F = años que le
#    faltan para terminar el mandato:
#       con_su_lado_if = a + b * F_it + g * Legislativo_i + d * F_it * Legislativo_i + año + e
#    Predicción: b < 0 (más alineado al acercarse el fin) y d < 0 (más en
#    los nombrados por el Congreso, Resultado 7).
# Errores estándar agrupados por ministro.

source("modelo/comun.R")
per <- periodos_ministros()
per <- per[per$incluido, ]

correr <- function(nombre, b) {
  b <- b[b$anio >= 2006, ]
  b <- marcar_disidencia(b)
  v <- con_periodo(b, per)
  v <- v[v$cat %in% c("ejecutivo", "legislativo", "suprema"), ]
  v$E <- as.integer(v$cat == "ejecutivo"); v$L <- as.integer(v$cat == "legislativo")

  # ---- H4 ----
  f4 <- lm(disiente ~ E + L + factor(anio), v)
  r4 <- resumen(f4, c("E", "L"), v$ministro_norm)
  tasas <- round(100 * tapply(v$disiente, v$cat, mean), 1)

  # ---- H5 ----
  s <- v[!is.na(v$lado), ]
  tot <- aggregate(cbind(n = 1, a = y) ~ id_fallo + lado, s, sum)
  s <- merge(s, tot, by = c("id_fallo", "lado"))
  s$n_otros <- s$n - 1; s$a_otros <- s$a - s$y
  s <- s[s$n_otros >= 1 & 2 * s$a_otros != s$n_otros, ]         # mayoría clara del resto del lado
  s$lado_quiere <- as.integer(2 * s$a_otros > s$n_otros)
  maj <- aggregate(cbind(n = 1, a = y) ~ id_fallo + lado, v[!is.na(v$lado), ], sum)
  maj <- maj[2 * maj$a != maj$n, ]; maj$m <- as.integer(2 * maj$a > maj$n)
  w <- reshape(maj[, c("id_fallo", "lado", "m")], idvar = "id_fallo", timevar = "lado", direction = "wide")
  divididos <- w$id_fallo[!is.na(w$m.der) & !is.na(w$m.izq) & w$m.der != w$m.izq]
  s <- s[s$id_fallo %in% divididos, ]
  s$con_lado <- as.integer(s$y == s$lado_quiere)
  s$F <- s$ter - s$anio
  f5 <- lm(con_lado ~ F * L + factor(anio), s)
  r5 <- resumen(f5, c("F", "F:L"), s$ministro_norm)

  cat("\n==========", nombre, "==========\n")
  cat("H4. Disidencia media (%), desde 2006:\n"); print(tasas)
  cat("H4. Diferencia con la Corte Suprema (proporción), con efectos de año:\n"); print(r4)
  cat(sprintf("H5. Fallos divididos por lado: %d; votos: %d; ministros: %d; con su lado: %.1f%%\n",
              length(unique(s$id_fallo)), nrow(s), length(unique(s$ministro_norm)), 100 * mean(s$con_lado)))
  print(r5)
}

correr("Base nueva (series agrupadas)", leer_base_nueva())
correr("Base del paper (series agrupadas)", leer_base_paper())
