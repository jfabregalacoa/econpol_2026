# Trabajo final, Economía Política Formal 2026
# Figuras del juego de nominación y de las vacancias del TC.
# Correr desde la raíz del repositorio:
#   Rscript trabajo_final/codigo/figuras_trabajo_final.R
# Produce:
#   trabajo_final/figuras/fig1_juego_nominacion.png
#   trabajo_final/figuras/fig2_vacancias_tc.png
#   y escribe en pantalla la tabla de días de vacancia.

dir_fig <- "trabajo_final/figuras"

# ---- Figura 1: el juego de nominación en la recta --------------------------
# Bloques simétricos: x_B = -h, x_A = +h (centro en 0). Vacancia vale -c^2,
# así que cada bloque acepta a un candidato a distancia <= c de su ideal.
h <- 1
png(file.path(dir_fig, "fig1_juego_nominacion.png"), width = 1800, height = 1500, res = 200)
par(mfrow = c(3, 1), mar = c(2.5, 1, 3, 1))

dibujar <- function(c, titulo, paquete = FALSE) {
  plot(NA, xlim = c(-2.4, 2.4), ylim = c(-1, 1.4), axes = FALSE, xlab = "", ylab = "", main = titulo, cex.main = 1.25)
  # zonas de tolerancia: candidatos que cada bloque prefiere a la vacancia
  rect(-h - c, 0.35, -h + c, 0.75, col = adjustcolor("#2166ac", 0.25), border = NA)
  rect(h - c, -0.25, h + c, 0.15, col = adjustcolor("#b2182b", 0.25), border = NA)
  text(-h - c + 0.05, 0.95, "B acepta", adj = 0, col = "#2166ac", cex = 1)
  text(h + c - 0.05, -0.45, "A acepta", adj = 1, col = "#b2182b", cex = 1)
  segments(-2.4, -0.7, 2.4, -0.7, lwd = 2)
  points(c(-h, 0, h), rep(-0.7, 3), pch = c(19, 3, 19), col = c("#2166ac", "black", "#b2182b"), cex = 1.6)
  text(c(-h, 0, h), -0.95, c(expression(x[B]), "centro", expression(x[A])), cex = 1.1)
  if (c < h) {
    text(0, 0.25, "las zonas no se tocan: cupo vacante", font = 2, cex = 1.1)
  } else if (!paquete) {
    t1 <- min(h, -h + c)
    points(t1, -0.7, pch = 17, cex = 2.2)
    text(t1, -0.42, expression(theta[1]^"*"), cex = 1.2)
  } else {
    s <- min(h, sqrt(c^2 - h^2))
    points(c(-s, s), c(-0.7, -0.7), pch = 17, cex = 2.2)
    text(c(-s, s), -0.42, c("nombrado de B", "nombrado de A"), cex = 1)
  }
}
dibujar(1.2, "a) Un cupo, c = 1,2 > h = 1: hay acuerdo y A elige el punto aceptable más cercano a él (0,2)")
dibujar(0.8, "b) Un cupo, c = 0,8 < h = 1: ningún candidato les sirve a los dos")
dibujar(1.2, "c) Dos cupos en paquete, c = 1,2: cada bloque nombra uno, a 0,66 del centro", paquete = TRUE)
dev.off()

# ---- Tabla y Figura 2: vacancias de los cupos del TC -----------------------
v <- read.csv("trabajo_final/datos/vacancias_tc.csv", stringsAsFactors = FALSE, encoding = "UTF-8")
v$dias_vacante <- as.numeric(as.Date(v$inicio) - as.Date(v$fin_periodo))
print(v[, c("cupo", "regla", "sale", "entra", "fin_periodo", "inicio", "dias_vacante", "rechazos_previos")], row.names = FALSE)

png(file.path(dir_fig, "fig2_vacancias_tc.png"), width = 2000, height = 1000, res = 200)
par(mar = c(3, 13, 2.5, 1))
filas <- c("Suplentes (Presidente + 2/3 Senado)", "Corte Suprema", "Presidente (sin veto)",
           "Cámara + Senado (2/3 y 2/3)", "Senado (2/3)")
x0 <- as.Date("2010-01-01"); x1 <- as.Date("2026-12-31")
plot(NA, xlim = c(x0, x1), ylim = c(0.5, 5.5), yaxt = "n", xlab = "", ylab = "", xaxt = "n",
     main = "Cupos ocupados (gris) y vacantes (rojo), 2010-2026")
axis(1, at = as.Date(paste0(seq(2010, 2026, 2), "-01-01")), labels = seq(2010, 2026, 2))
axis(2, at = 1:5, labels = filas, las = 1, cex.axis = 0.8)
for (k in 1:5) rect(x0, k - 0.25, x1, k + 0.25, col = "grey85", border = NA)
fila_de <- c("Senado 1" = 5, "Senado 2" = 5, "Cámara 1" = 4, "Cámara 2" = 4, "Presidente" = 3,
             "Corte Suprema" = 2, "Suplentes" = 1)
for (k in seq_len(nrow(v))) {
  a <- as.Date(v$fin_periodo[k]); b <- as.Date(v$inicio[k])
  if (b > a) rect(a, fila_de[v$cupo[k]] - 0.25, b, fila_de[v$cupo[k]] + 0.25, col = "#d6604d", border = NA)
}
# rechazos del Senado a la propuesta de la Cámara y aprobación final
points(as.Date(c("2022-06-28", "2023-06-20")), c(4, 4), pch = 4, lwd = 3, cex = 1.6)
points(as.Date("2024-01-11"), 4, pch = 19, cex = 1.4)
abline(v = as.Date("2024-01-12"), lty = 2)
text(as.Date("2024-01-12"), 5.45, "vencen Letelier y Pozo: el TC quedaría\nen el quórum mínimo de 8", pos = 2, cex = 0.7)
text(as.Date("2018-06-01"), 3.55, "x = el Senado rechaza a la candidata (Precht)", cex = 0.7)
text(as.Date("2017-07-01"), 1.45, "aprox.", cex = 0.7)
text(as.Date("2025-12-01"), 0.6, "demora del Presidente", cex = 0.7)
dev.off()
cat("Listo: figuras en", dir_fig, "\n")
