# Modelización de datos multidimensionales

Proyecto académico de la asignatura **Modelización de datos multidimensionales**, centrado en dos metodologías estadísticas complementarias: la modelización de dependencias mediante cópulas y el análisis de datos funcionales (FDA).

**Autores:** Luca Mutzette · Marco Sotgiu · Michele Sciarra

## Objetivo del proyecto

El objetivo es estudiar estructuras de dependencia y variabilidad que no pueden describirse adecuadamente mediante análisis univariantes. Para ello se utilizan dos conjuntos de datos reales del UCI Machine Learning Repository, con un análisis preliminar y un estudio estadístico específico para cada caso.

## Casos de estudio

### Caso 1 — Modelización de dependencias mediante cópulas

**Datos:** Wine Quality (vino tinto portugués). De las 1.599 observaciones originales se eliminan 240 registros completamente duplicados, obteniendo 1.359 observaciones. Se estudian cuatro propiedades fisicoquímicas: alcohol, densidad, acidez fija y pH.

**Metodología:** análisis exploratorio y concordancia de Kendall y Spearman, pseudo-observaciones, ajuste de cópulas bivariantes y multivariantes (gaussiana, Student-t, R-Vine y C-Vine), selección mediante AIC y BIC, contrastes de bondad de ajuste mediante bootstrap, estimación de las marginales y simulación conjunta.

**Resultados principales:**

- La acidez fija y el pH presentan una dependencia negativa importante; la densidad y la acidez fija, una dependencia positiva.
- La R-Vine, con estructura D-Vine en el ajuste obtenido, es el modelo preferido según BIC.
- Las marginales seleccionadas son Lognormal (alcohol), Logística (densidad y pH) y Gamma generalizada (acidez fija).
- Solo la marginal del pH no es rechazada por el contraste chi-cuadrado. La selección relativa por BIC no garantiza un buen ajuste absoluto de la distribución conjunta.

### Caso 2 — Análisis de datos funcionales

**Datos:** Seoul Bike Sharing Demand. Los 8.760 registros horarios abarcan 365 días, del 1 de diciembre de 2017 al 30 de noviembre de 2018. Se conservan 352 jornadas con servicio operativo durante las 24 horas, representadas mediante una matriz de 352 × 24 valores horarios.

**Metodología:** construcción de perfiles diarios, suavizado con bases B-spline y Fourier, selección mediante validación cruzada generalizada (GCV), media, variabilidad, covarianza y derivadas funcionales, profundidad funcional, boxplot funcional, MS-Plot y análisis de componentes principales funcionales (FPCA).

**Resultados principales:**

- Se seleccionan B-splines cúbicas penalizadas con 21 funciones base y un parámetro de suavizado cercano a 0,032.
- De lunes a viernes se observan dos picos de demanda (aproximadamente a las 8:00 y a las 18:00), mientras que los fines de semana muestran un máximo más amplio por la tarde.
- El boxplot funcional no detecta curvas atípicas; el MS-Plot identifica 39 jornadas (11,1 %).
- Las cuatro primeras componentes principales funcionales explican aproximadamente el 98,1 % de la variabilidad total.

Las conclusiones de ambos casos son descriptivas y no deben interpretarse como relaciones causales. Los informes detallan las limitaciones de los métodos y de los datos.

## Documentos del proyecto

Los documentos se presentan en el orden recomendado de lectura y ejecución.

| Nº | Documento | Código fuente | Informe |
| --- | --- | --- | --- |
| 1 | Análisis preliminar del vino | [Quarto](scripts/1.%20An%C3%A1lisis%20preliminar%20del%20vino.qmd) | [HTML](reports/1.%20An%C3%A1lisis%20preliminar%20del%20vino.html) |
| 2 | Modelización de dependencias mediante cópulas | [Quarto](scripts/2.%20Modelizaci%C3%B3n%20de%20dependencias%20mediante%20c%C3%B3pulas.qmd) | [HTML](reports/2.%20Modelizaci%C3%B3n%20de%20dependencias%20mediante%20c%C3%B3pulas.html) |
| 3 | Análisis preliminar de bicicletas de Seúl | [Quarto](scripts/3.%20An%C3%A1lisis%20preliminar%20de%20bicicletas%20de%20Se%C3%BAl.qmd) | [HTML](reports/3.%20An%C3%A1lisis%20preliminar%20de%20bicicletas%20de%20Se%C3%BAl.html) |
| 4 | Análisis de datos funcionales | [Quarto](scripts/4.%20An%C3%A1lisis%20de%20datos%20funcionales.qmd) | [HTML](reports/4.%20An%C3%A1lisis%20de%20datos%20funcionales.html) |

Los informes HTML incluyen las tablas y figuras de los análisis y contienen sus recursos incorporados. Para visualizarlos correctamente, descargarlos y abrirlos con un navegador web local; no es necesario instalar R para consultar los resultados ya generados.

## Presentación oral

La presentación resume los dos casos de estudio, la metodología empleada, los resultados y las conclusiones principales.

- [Ver presentación HD en línea](https://lucamutzette.github.io/copulas-and-functional-data-analysis/Modelizaci%C3%B3n%20de%20datos%20multidimensionales%20%28escaleta%29/index.html)
- [Reproductor original de Keynote](https://lucamutzette.github.io/copulas-and-functional-data-analysis/Modelizaci%C3%B3n%20de%20datos%20multidimensionales%20%28escaleta%29/keynote.html)
- [Archivos fuente de la presentación HTML](Modelizaci%C3%B3n%20de%20datos%20multidimensionales%20%28escaleta%29/)
- [Presentación en PowerPoint (.pptx)](Modelizaci%C3%B3n%20de%20datos%20multidimensionales%20%28escaleta%29.pptx)

El visor HD utiliza los PDF originales de las 27 diapositivas y PDF.js (versión fijada, cargada desde CDN) para adaptar el renderizado a la resolución de la pantalla. Permite navegar con las flechas, seleccionar una diapositiva, utilizar pantalla completa y abrir el PDF individual. No conserva las animaciones de Keynote; para ellas se mantiene el reproductor original. La versión HD se consulta desde GitHub Pages sin descargar el repositorio.

## Estructura del repositorio

```text
copulas-and-functional-data-analysis/
├── data/
│   ├── winequality-red.csv
│   ├── winequality-red-clean.csv
│   ├── winequality.names
│   ├── SeoulBikeData.csv
│   ├── seoul_curvas_352x24.csv
│   └── seoul_metadatos_352.csv
├── scripts/                    # Cuatro documentos Quarto (.qmd)
├── reports/                    # Cuatro informes HTML
│   └── figures/                # Figuras exportadas de los análisis
│       ├── caso1_preliminar/
│       ├── caso1/
│       ├── caso2_preliminar/
│       └── caso2/
├── Modelización de datos multidimensionales (escaleta)/  # Presentación HTML
│   ├── index.html              # Visor HD
│   ├── keynote.html            # Reproductor original
│   └── assets/                 # Recursos de la presentación
├── Modelización de datos multidimensionales (escaleta).pptx  # Presentación PowerPoint
├── renv/                       # Configuración de dependencias
├── renv.lock                   # Versiones de los paquetes de R
├── .Rprofile
├── .gitignore
├── progetto-multivariata.Rproj
└── README.md
```

Los datos originales se conservan por separado de los datos derivados. Los documentos 1 y 3 generan los CSV utilizados por los documentos 2 y 4, respectivamente.

## Reproducción de los análisis

### Requisitos

- [R](https://cran.r-project.org/) (versión registrada en `renv.lock`: 4.6.1).
- [Quarto](https://quarto.org/docs/get-started/).
- [RStudio](https://posit.co/download/rstudio-desktop/) (recomendado).
- Git y acceso al repositorio, si se desea clonarlo.

Las bibliotecas principales son `copula`, `VineCopula`, `fitdistrplus`, `fGarch`, `flexsurv`, `sn`, `fda`, `fdaoutlier` y `tidyverse`. El entorno se gestiona mediante `renv`; no es necesario instalar cada paquete manualmente.

### 1. Obtener el proyecto

```bash
git clone https://github.com/lucamutzette/copulas-and-functional-data-analysis.git
cd copulas-and-functional-data-analysis
```

También se puede descargar el repositorio como ZIP desde GitHub y descomprimirlo. Si el repositorio es privado, se requieren permisos de acceso.

### 2. Restaurar el entorno de R

Abrir `progetto-multivariata.Rproj` con RStudio o iniciar R desde la raíz del proyecto. En la consola de R, ejecutar:

```r
renv::restore()
```

Si `renv` no está disponible, instalarlo primero con `install.packages("renv")` y volver a ejecutar la restauración. Esta operación utiliza el archivo `renv.lock` para recuperar las versiones registradas de los paquetes. Según el sistema operativo, pueden ser necesarias herramientas de compilación o bibliotecas del sistema.

### 3. Generar los informes

Desde el proyecto de RStudio, abrir cada archivo de `scripts/` y utilizar **Render**, en el orden 1 → 2 → 3 → 4.

También se pueden ejecutar los siguientes comandos desde una terminal situada en la raíz del proyecto, utilizando el entorno R restaurado:

```bash
quarto render "scripts/1. Análisis preliminar del vino.qmd" --to html
quarto render "scripts/2. Modelización de dependencias mediante cópulas.qmd" --to html
quarto render "scripts/3. Análisis preliminar de bicicletas de Seúl.qmd" --to html
quarto render "scripts/4. Análisis de datos funcionales.qmd" --to html
```

Quarto genera normalmente los HTML junto a sus archivos fuente. Para actualizar las copias finales del repositorio, trasladar los HTML generados a `reports/`. Los propios documentos exportan las figuras a `reports/figures/` y los análisis preliminares actualizan los CSV derivados en `data/`.

El análisis de cópulas incluye contrastes bootstrap con 1.000 réplicas y comprobaciones con distintas semillas, por lo que su ejecución puede requerir más tiempo que la de los documentos preliminares.

## Fuentes de datos y referencias

- **Wine Quality:** Cortez, P., Cerdeira, A., Almeida, F., Matos, T. y Reis, J. (2009). *Modeling wine preferences by data mining from physicochemical properties*. Decision Support Systems, 47(4), 547–553. [Artículo (DOI)](https://doi.org/10.1016/j.dss.2009.05.016) · [Conjunto de datos UCI](https://archive.ics.uci.edu/dataset/186/wine+quality).
- **Seoul Bike Sharing Demand:** [UCI Machine Learning Repository](https://archive.ics.uci.edu/dataset/560/seoul+bike+sharing+demand).
- **Material docente:** temas de la asignatura sobre cópulas y análisis de datos funcionales, utilizados como referencia metodológica.

## Derechos de autor, licencias y citación

- **Trabajo original:** © 2026 Luca Mutzette, Marco Sotgiu y Michele Sciarra. Todos los derechos reservados. Véase [LICENSE](LICENSE).
- **Datos originales y adaptaciones identificadas:** CC BY 4.0. Véanse las atribuciones y las modificaciones en [data/LICENSE.md](data/LICENSE.md).
- **Componentes de terceros:** conservan sus propias licencias. Véase [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
- **Citación académica:** Mutzette, L., Sotgiu, M. y Sciarra, M. (2026). *Modelización de datos multidimensionales* [Proyecto académico]. GitHub. https://github.com/lucamutzette/copulas-and-functional-data-analysis. Los metadatos de citación están disponibles en [CITATION.cff](CITATION.cff).

La disponibilidad pública del repositorio no implica una licencia de código abierto para el trabajo original de sus autores.
