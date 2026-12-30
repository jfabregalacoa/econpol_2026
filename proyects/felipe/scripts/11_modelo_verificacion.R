# El modelo en números: comprueba las proposiciones del informe y dibuja la figura del umbral.
#
# Uso (desde proyects/felipe/):
#   Rscript scripts/11_modelo_verificacion.R
#
# Salida: figs/fig0_modelo_umbral.png. No usa datos.
#
# Para miles de combinaciones de parámetros al azar, calcula la utilidad del alcalde en sus seis planes posibles
# (nada, obra nueva o mejoramiento; mantener o no) y compara la elección óptima con lo que dicen las proposiciones.
# No reemplaza las demostraciones del apéndice: sirve para detectar errores de álgebra.

suppressMessages(library(ggplot2))
set.seed(2026)

# Utilidad del alcalde. j: 1 = nada, 2 = mejoramiento (R), 3 = obra nueva (N); e = 1 si puede repostular.
U <- function(q, e, j, m) with(q, {
  th <- c(0, thR, thN)[j]; g <- c(0, gR, gN)[j]; B <- c(0, BR, BN)[j]
  v * B - c * m + e * d * (pi + th) * (V + m * h - g) + a * (B - b * g + m * (b * H - c))
})
valor <- function(q, e, j) max(U(q, e, j, 0), U(q, e, j, 1))         # j dado, con la mejor mantención
sortear <- function(igual) {
  gR <- runif(1, 0, 10); thR <- runif(1, .01, .2)
  gN <- gR + runif(1, .1, 20)
  list(pi = runif(1, .05, .5), thR = thR, thN = if (igual) thR else thR + runif(1, .005, .25), gR = gR, gN = gN,
       BR = runif(1, 0, 20), BN = runif(1, 0, 20), v = runif(1, .1, 1), h = runif(1, .1, 15), H = runif(1, 0, 20),
       c = runif(1, .1, 15), a = runif(1, 0, 1), b = runif(1, .5, 1), d = runif(1, .5, 1), V = gN + runif(1, 0, 400))
}
tol <- 1e-8; n <- 5000
for (r in seq_len(n)) {
  q <- sortear(FALSE); th <- c(0, q$thR, q$thN); g <- c(0, q$gR, q$gN); P <- q$pi + th
  # Proposición 1: umbrales de costo de la mantención
  c0 <- q$a * q$b * q$H / (1 + q$a); c1 <- (q$a * q$b * q$H + q$d * P * q$h) / (1 + q$a)
  for (j in 1:3) stopifnot((U(q, 0, j, 1) >= U(q, 0, j, 0)) == (q$c <= c0), (U(q, 1, j, 1) >= U(q, 1, j, 0)) == (q$c <= c1[j]))
  # En el óptimo completo: si el impedido mantiene, el que puede repostular también
  mejor <- function(e) { u <- outer(1:3, 0:1, Vectorize(function(j, m) U(q, e, j, m))); which(u == max(u), arr.ind = TRUE)[1, 2] - 1 }
  stopifnot(mejor(1) >= mejor(0))
  # Proposición 2: diferencia en la ganancia de inaugurar, con m dado
  for (j in 2:3) for (m in 0:1) {
    dif <- (U(q, 1, j, m) - U(q, 1, 1, m)) - (U(q, 0, j, m) - U(q, 0, 1, m))
    stopifnot(abs(dif - q$d * (th[j] * (q$V + m * q$h) - P[j] * g[j])) < tol)
    # Con la mejor mantención: el término adicional S está entre 0 y d*th*h
    S <- (valor(q, 1, j) - valor(q, 1, 1)) - (valor(q, 0, j) - valor(q, 0, 1)) - q$d * (th[j] * q$V - P[j] * g[j])
    stopifnot(S > -tol, S < q$d * th[j] * q$h + tol)
  }
  # Proposición 4: umbral de V con visibilidades distintas, con m dado
  Vu <- (P[3] * g[3] - P[2] * g[2]) / (th[3] - th[2])
  for (m in 0:1) {
    dif <- (U(q, 1, 3, m) - U(q, 1, 2, m)) - (U(q, 0, 3, m) - U(q, 0, 2, m))
    if (abs(q$V + m * q$h - Vu) > 1e-6) stopifnot((dif > 0) == (q$V + m * q$h > Vu))
  }
  # Complementariedad: con un costo k de hacer ambas cosas, el umbral de mantención se mueve (e*d*th*h - k)/(1 + a)
  k <- runif(1, 0, 5)
  for (e in 0:1) for (j in 2:3) {
    gan <- function(cc, obra) { q$c <- cc; U(q, e, obra, 1) - U(q, e, obra, 0) - k * (obra > 1) }
    umb <- function(i) uniroot(gan, c(-1e4, 1e4), obra = i, tol = 1e-10)$root
    stopifnot(abs(umb(j) - umb(1) - (e * q$d * th[j] * q$h - k) / (1 + q$a)) < 1e-6)
  }
  # Proposición 3: igual visibilidad, en el óptimo completo
  q <- sortear(TRUE)
  D <- function(e) valor(q, e, 3) - valor(q, e, 2)
  stopifnot(abs(D(0) - D(1) - q$d * (q$pi + q$thN) * (q$gN - q$gR)) < tol)
}
cat("Proposiciones 1 a 4 comprobadas en", n, "combinaciones de parámetros al azar.\n")

# Figura: quién se inclina más por la obra nueva, según su visibilidad y el valor de seguir en el cargo.
p <- .5; thR <- .10; gN <- 20; gR <- 5; h <- 10
x <- seq(.1005, .4, length.out = 600)
f <- data.frame(x, y = pmin(((p + x) * gN - (p + thR) * gR) / (x - thR) - h, 300))
ej <- data.frame(x = .15, y = c(60, 250), t = c("Ejemplo con V = 60", "Ejemplo con V = 250"))
g <- ggplot(f, aes(x, y)) +
  geom_ribbon(aes(ymin = y, ymax = 300), fill = "#dbe8f8") + geom_ribbon(aes(ymin = 0, ymax = y), fill = "#fbe6da") +
  geom_line(data = f[f$y < 300, ], colour = "#3d3c39", linewidth = .6) +
  annotate("text", x = .30, y = 190, size = 2.9, lineheight = 1, label = "Domina el motivo electoral:\nquien puede repostular se inclina\nmás por la obra nueva") +
  annotate("text", x = .255, y = 25, size = 2.9, lineheight = 1, label = "Domina la cuenta al sucesor:\nel impedido se inclina más por la obra nueva") +
  geom_point(data = ej, size = 1.8) + geom_text(data = ej, aes(label = t), hjust = 0, nudge_x = .005, size = 2.6) +
  scale_x_continuous(expand = c(0, 0), limits = c(.1, .4), labels = function(v) format(v, decimal.mark = ",")) +
  scale_y_continuous(expand = c(0, 0), limits = c(0, 300)) +
  labs(x = "Efecto electoral de la obra nueva (θN); el del mejoramiento es θR = 0,10", y = "Valor de seguir en el cargo (V)") +
  theme_minimal(base_size = 9) + theme(panel.grid = element_blank(), plot.margin = margin(6, 12, 4, 4))
ggsave("figs/fig0_modelo_umbral.png", g, width = 6, height = 3.3, dpi = 300, bg = "white")
