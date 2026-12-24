# Polarizacion de la Camara de Diputados por periodo legislativo (h del modelo)
#
# Usa los puntos ideales de Fabrega Lacoa (2025, Data in Brief 63, 112163),
# modelo dinamico (emIRT::dynIRT), que hace comparables los periodos.
# Datos: https://github.com/jfabregalacoa/monitor_congreso (licencia CC BY-NC-SA).
#
# h = mitad de la distancia entre la mediana del bloque de derecha y la del
# bloque de izquierda/centroizquierda (en el modelo, x_A = xbar + h, x_B = xbar - h).
# Se corre desde la carpeta raiz del repositorio.

archivo <- "trabajo_final/datos/fabrega_ideologia_camara_2002_2026_long.csv"
url <- paste0("https://raw.githubusercontent.com/jfabregalacoa/monitor_congreso/master/",
              "Harvard%20Dataverse/Ideology%20estimates/",
              "ideologia_congreso_chile_2002_2026_long_format.csv")
if (!file.exists(archivo)) download.file(url, archivo, mode = "wb")

d <- read.csv(archivo, encoding = "UTF-8")
d <- d[!is.na(d$dim_ideology), ]

izq <- c("PEV", "PCS", "IGUAL", "COMUNES", "PC", "FRVS", "RD", "PH", "PS", "PL",
         "PPD", "PR", "LIBERAL", "DC")
der <- c("RN", "UDI", "PSC", "EVOP", "PREP", "PRI", "AMPL")
# Fuera de los bloques: independientes (IND) y PDG.

periodos <- c(Periodo_1 = "2002-2006", Periodo_2 = "2006-2010", Periodo_3 = "2010-2014",
              Periodo_4 = "2014-2018", Periodo_5 = "2018-2022", Periodo_6 = "2022-2026")

h_bloques <- function(x, izq_set = izq, f = median) {
  (f(x$dim_ideology[x$party_1 %in% der]) - f(x$dim_ideology[x$party_1 %in% izq_set])) / 2
}

set.seed(1)
tabla <- t(sapply(names(periodos), function(p) {
  x <- d[d$Period == p, ]
  boot <- replicate(2000, h_bloques(x[sample(nrow(x), replace = TRUE), ]))
  km <- sort(kmeans(x$dim_ideology, centers = c(-1, 1))$centers)  # bloques sin usar partidos
  c(h = h_bloques(x),
    ic_bajo = unname(quantile(boot, 0.025)), ic_alto = unname(quantile(boot, 0.975)),
    h_sin_DC = h_bloques(x, setdiff(izq, "DC")),
    h_medias = h_bloques(x, f = mean),
    h_kmeans = (km[2] - km[1]) / 2)
}))
rownames(tabla) <- periodos
cat("\nDistancia de cada bloque al centro (h), Camara de Diputados, modelo dinamico\n")
print(round(tabla, 2))

# Cotas para c en los cupos de la Camara (seccion 4.3):
#  2011 y 2013 (Congreso 2010-2014, sin riesgo de quorum): hubo acuerdo  -> c_bajo >= h
#  2022-2023 (Congreso 2022-2026, sin riesgo de quorum): bloqueo         -> c_bajo <  h
#  enero 2024 (mismo Congreso, quorum amenazado): acuerdo                -> c_alto >= h
h1014 <- tabla["2010-2014", "h"]; h2226 <- tabla["2022-2026", "h"]
cat(sprintf("\n%.2f <= c_bajo < %.2f <= c_alto\n", h1014, h2226))
