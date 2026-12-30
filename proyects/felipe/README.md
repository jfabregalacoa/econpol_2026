# ¿Inaugurar o mantener?

Trabajo final de Economía Política Formal 2026, de Felipe Arenas. Estudia cómo influyen los incentivos electorales en las decisiones municipales de invertir en espacios públicos y de mantenerlos, a partir del límite a la reelección de alcaldes en Chile.

**El documento final es [`informe/informe.pdf`](informe/informe.pdf).** Contiene el ejercicio teórico (Parte I) y el empírico (Parte II).

## Cómo reproducirlo

Se necesita R (se usó la versión 4.6.1), [Quarto](https://quarto.org) y una distribución de LaTeX. Los paquetes de R son:

```r
install.packages(c("bit64", "dplyr", "fixest", "ggplot2", "knitr", "modelsummary", "readr",
                   "readxl", "rmarkdown", "stringi", "tidyr"))
```

Desde esta carpeta:

```
Rscript scripts/00_reproducir.R
quarto render informe/informe.qmd
```

El primer comando tarda cerca de un minuto. Parte de los datos procesados que ya están en `datos/`.

## Qué hace cada script

| Script | Qué hace | ¿Lo corre `00_reproducir.R`? |
|---|---|---|
| `04_servel_alcaldes.R` | Resultados electorales: quién ganó, quién repostuló y quién quedó impedido | No (necesita los originales) |
| `05_bip_espacio_publico.R` | Obras municipales por comuna, año y tipo | No (necesita los originales) |
| `06_figura2_bip_ep.R` | Figura descriptiva de las obras | Sí |
| `07_panel_comuna_anio.R` | Une las tres fuentes en una fila por comuna y año | Sí |
| `08_estimar_h1.R` | Mantención (H1) | Sí |
| `09_estimar_h3.R` | Cantidad y composición de las obras (H2 y H3) | Sí |
| `10_extensiones_robustez.R` | Seguridad electoral, complementariedad, visibilidad, calendario, placebo y robustez | Sí |
| `11_modelo_verificacion.R` | Comprueba numéricamente las proposiciones y dibuja la figura del modelo | Sí |

Los scripts `01` a `03` son de una versión anterior y el informe no los usa, salvo `datos/sinim_felipe.csv`, que produce el `02`.

## Fuentes de datos

| Fuente | Qué aporta | Dónde está |
|---|---|---|
| BIP histórico, Ministerio de Desarrollo Social (foto de octubre de 2026) | Obras que postulan los municipios | [Descarga](https://bid-ckan.ministeriodesarrollosocial.gob.cl/dataset/proyectos-de-inversion-rdata), 330 MB. Guardar en `cache/bip_historico/` |
| Servel, "Alcaldes, datos de elección" 2012, 2016, 2021 y 2024 | Alcaldes electos, márgenes y candidatos | Descargar desde servel.cl, 140 MB. Guardar en `fuentes/servel/` |
| SINIM | Mantención, superficie de áreas verdes, población e ingresos | `datos/sinim_felipe.csv` y `fuentes/sinim/` |

Para rehacer también los pasos 04 y 05, el encabezado de cada script indica el comando exacto.
