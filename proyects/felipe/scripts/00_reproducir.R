# Rehace el panel, las estimaciones y las figuras con los datos incluidos en el repositorio.
#
# Uso (desde proyects/felipe/):
#   Rscript scripts/00_reproducir.R
#
# No corre 04 (Servel) ni 05 (BIP), que necesitan los archivos originales; ver README.md.

scripts <- c("06_figura2_bip_ep.R", "07_panel_comuna_anio.R", "08_estimar_h1.R", "09_estimar_h3.R",
             "10_extensiones_robustez.R", "11_modelo_verificacion.R")
rscript <- file.path(R.home("bin"), "Rscript")
for (s in scripts) {
  cat("\n#####", s, "\n")
  if (system2(rscript, file.path("scripts", s)) != 0) stop("Falló ", s)
}
cat("\nListo. Ahora: quarto render informe/informe.qmd\n")
