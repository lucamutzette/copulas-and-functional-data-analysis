# ============================================================
# ANÁLISIS PRELIMINAR DEL DATASET RED WINE QUALITY
# Objetivo: seleccionar cuatro variables para el análisis de
# cópulas y decidir cómo tratar los registros duplicados.
# No se ajustan distribuciones marginales ni cópulas.
# ============================================================

# Ejecutar desde la carpeta raíz del proyecto de RStudio.
ruta_datos <- file.path("data", "winequality-red.csv")
if (!file.exists(ruta_datos)) {
  stop("No se encuentra data/winequality-red.csv. Ejecuta el script desde la raíz del proyecto.")
}

# Los gráficos se guardan aquí, listos para la presentación.
carpeta_figuras <- file.path("reports", "figuras_analisis_preliminar")
dir.create(carpeta_figuras, recursive = TRUE, showWarnings = FALSE)

# Etiquetas cortas para mejorar la legibilidad de los gráficos.
etiquetas <- c(
  fixed.acidity = "Acidez fija",
  volatile.acidity = "Acidez volátil",
  citric.acid = "Ácido cítrico",
  residual.sugar = "Azúcar residual",
  chlorides = "Cloruros",
  free.sulfur.dioxide = "SO2 libre",
  total.sulfur.dioxide = "SO2 total",
  density = "Densidad",
  pH = "pH",
  sulphates = "Sulfatos",
  alcohol = "Alcohol"
)

# ============================================================
# 1. ANÁLISIS EXPLORATORIO DEL DATASET
# ============================================================

# 1.1 Carga y exploración inicial
wine <- read.csv(ruta_datos, sep = ";")
print(head(wine))
print(dim(wine))
str(wine)
print(summary(wine))

# 1.2 Calidad de los datos (duplicados en las 12 columnas)
n_faltantes <- sum(is.na(wine))
n_duplicados <- sum(duplicated(wine))
wine_unique <- unique(wine)

cat("\n--- CALIDAD DE LOS DATOS ---\n")
cat("Observaciones originales:", nrow(wine), "\n")
cat("Variables:", ncol(wine), "\n")
cat("Valores faltantes:", n_faltantes, "\n")
cat("Duplicados adicionales:", n_duplicados, "\n")
cat("Perfiles distintos:", nrow(wine_unique), "\n")

# 1.3 Distribución de las 11 variables fisicoquímicas y quality
png(file.path(carpeta_figuras, "01_distribuciones.png"),
    width = 3600, height = 2400, res = 260)
par(mfrow = c(3, 4), mar = c(3.5, 3.8, 2.5, 0.8),
    cex.axis = 0.85, cex.main = 1.05)

for (v in names(etiquetas)) {
  hist(wine[[v]], breaks = 30, main = etiquetas[[v]],
       xlab = "", ylab = "Frecuencia",
       col = "#B7DCEB", border = "white")
}

barplot(table(wine$quality), main = "Calidad (quality)",
        xlab = "Puntuación", ylab = "Frecuencia",
        col = "#B7DCEB", border = "white")
dev.off()

# ============================================================
# 2. ANÁLISIS DE CORRELACIONES Y SENSIBILIDAD A DUPLICADOS
# ============================================================

# 2.1 Se excluye quality por ser una valoración sensorial
# ordinal; la selección se limita a variables fisicoquímicas.
variables <- wine[, names(wine) != "quality", drop = FALSE]
variables_unique <- wine_unique[, names(wine_unique) != "quality", drop = FALSE]

cor_original <- cor(variables, method = "kendall")
cor_unique <- cor(variables_unique, method = "kendall")

cat("\n--- KENDALL: DATOS ORIGINALES ---\n")
print(round(cor_original, 3))
cat("\n--- KENDALL: SIN DUPLICADOS ---\n")
print(round(cor_unique, 3))

# 2.2 Dos mapas de calor con la misma escala de colores
colores <- colorRampPalette(c("#2166AC", "#FFFFFF", "#B2182B"))(101)

grafico_cor <- function(M, titulo) {
  n <- ncol(M)
  image(1:n, 1:n, t(M[n:1, ]),
        col = colores, zlim = c(-1, 1),
        axes = FALSE, xlab = "", ylab = "", main = titulo)
  axis(1, at = 1:n, labels = etiquetas[colnames(M)],
       las = 2, cex.axis = 0.78)
  axis(2, at = 1:n, labels = rev(etiquetas[rownames(M)]),
       las = 2, cex.axis = 0.78)
  box()
}

png(file.path(carpeta_figuras, "02_kendall_original_vs_sin_duplicados.png"),
    width = 4200, height = 2200, res = 260)
par(mfrow = c(1, 2), mar = c(9.5, 9.5, 3.5, 1.5), cex.main = 1.15)
grafico_cor(cor_original, "Datos originales (n = 1599)")
grafico_cor(cor_unique, "Sin duplicados (n = 1359)")
dev.off()

# 2.3 Magnitud de las diferencias de Kendall, sin diagonal
# Se utiliza el triángulo superior para no contar cada par dos veces.
diferencias <- cor_original - cor_unique
dif_pares <- abs(diferencias[upper.tri(diferencias)])

cat("\n--- DIFERENCIAS ENTRE CORRELACIONES ---\n")
print(round(diferencias, 4))
cat("Diferencia máxima absoluta:", round(max(dif_pares), 4), "\n")
cat("Diferencia media absoluta:", round(mean(dif_pares), 4), "\n")

# 2.4 Ranking de las parejas más correlacionadas
pares <- which(upper.tri(cor_original), arr.ind = TRUE)
ranking <- data.frame(
  Variable_1 = rownames(cor_original)[pares[, 1]],
  Variable_2 = colnames(cor_original)[pares[, 2]],
  Kendall = cor_original[pares],
  Kendall_abs = abs(cor_original[pares])
)
ranking <- ranking[order(-ranking$Kendall_abs), ]
rownames(ranking) <- NULL
cat("\n--- 15 PAREJAS CON MAYOR |KENDALL| ---\n")
print(head(ranking, 15), row.names = FALSE)

# 2.5 Comparación de distribuciones empíricas (ECDF)
# Es una comparación descriptiva; NO es un test de hipótesis.
vars <- names(variables)
diferencias_ecdf <- sapply(vars, function(v) {
  x <- sort(unique(wine[[v]]))
  F_original <- ecdf(wine[[v]])
  F_unique <- ecdf(wine_unique[[v]])
  max(abs(F_original(x) - F_unique(x)))
})

cat("\n--- DIFERENCIAS MÁXIMAS ENTRE ECDF ---\n")
print(round(sort(diferencias_ecdf, decreasing = TRUE), 4))

png(file.path(carpeta_figuras, "03_ecdf_original_vs_sin_duplicados.png"),
    width = 3600, height = 2400, res = 260)
par(mfrow = c(3, 4), mar = c(3.5, 3.7, 2.5, 0.8),
    cex.axis = 0.85, cex.main = 1.05)
for (v in vars) {
  plot(ecdf(wine[[v]]), main = etiquetas[[v]],
       xlab = "", ylab = "F(x)", col = "#2166AC",
       lwd = 2, verticals = TRUE, do.points = FALSE)
  lines(ecdf(wine_unique[[v]]), col = "#B2182B", lty = 2,
        lwd = 2, verticals = TRUE, do.points = FALSE)
}
plot.new()
legend("center", legend = c("Original", "Sin duplicados"),
       col = c("#2166AC", "#B2182B"),
       lty = c(1, 2), lwd = 2.5, bty = "n", cex = 1.15)
dev.off()

# ============================================================
# 3. SELECCIÓN JUSTIFICADA DE CUATRO VARIABLES
# ============================================================

# 3.1 Se consideran las 330 combinaciones de cuatro variables.
# Criterio: media de las seis correlaciones de Kendall absolutas.
grupos <- combn(names(variables), 4, simplify = FALSE)
puntuaciones <- sapply(grupos, function(v) {
  M <- abs(cor_original[v, v])
  mean(M[upper.tri(M)])
})

ranking_grupos <- data.frame(
  Variables = sapply(grupos, paste, collapse = " | "),
  Media_Kendall_abs = puntuaciones
)
ranking_grupos <- ranking_grupos[
  order(-ranking_grupos$Media_Kendall_abs), ]
rownames(ranking_grupos) <- NULL

cat("\n--- 10 MEJORES COMBINACIONES ---\n")
print(transform(head(ranking_grupos, 10),
                Media_Kendall_abs = round(Media_Kendall_abs, 3)),
      row.names = FALSE)

# 3.2 Comparación entre el grupo de mayor asociación y la
# selección final, que también considera la interpretación práctica.
grupo_maximo <- grupos[[which.max(puntuaciones)]]
media_maxima <- max(puntuaciones)

# Selección final: cuatro propiedades interpretables y dependencias
# de distinta intensidad (incluidas asociaciones muy débiles).
seleccion <- c("alcohol", "density", "fixed.acidity", "pH")
M_seleccion <- cor_original[seleccion, seleccion]
media_seleccion <- mean(abs(M_seleccion[upper.tri(M_seleccion)]))

cat("\n--- COMPARACIÓN DE GRUPOS ---\n")
cat("Mayor media |Kendall|:", paste(grupo_maximo, collapse = ", "), "\n")
cat("Media del grupo máximo:", round(media_maxima, 3), "\n")
cat("Grupo seleccionado:", paste(seleccion, collapse = ", "), "\n")
cat("Media del grupo seleccionado:", round(media_seleccion, 3), "\n")
cat("Motivo: interpretación fisicoquímica y diversidad de dependencias.\n")
print(round(M_seleccion, 3))

# 3.3 Matriz de dispersión de las cuatro variables
png(file.path(carpeta_figuras, "04_dispersion_variables_seleccionadas.png"),
    width = 3300, height = 3300, res = 260)
par(mar = c(3, 3, 4, 1))
pairs(wine[seleccion], labels = etiquetas[seleccion],
      pch = 16, col = adjustcolor("#2563EB", alpha.f = 0.16),
      cex = 0.40, cex.labels = 1.5,
      main = "Relaciones entre las variables seleccionadas")
dev.off()

# 3.4 Mapa de calor del grupo seleccionado con valores de tau
png(file.path(carpeta_figuras, "05_kendall_variables_seleccionadas.png"),
    width = 2400, height = 2200, res = 260)
par(mar = c(8, 9, 4, 2))
grafico_cor(M_seleccion, "Kendall: cuatro variables seleccionadas")
n <- ncol(M_seleccion)
for (i in seq_len(n)) {
  for (j in seq_len(n)) {
    valor <- M_seleccion[i, j]
    text(j, n - i + 1, labels = sprintf("%.3f", valor),
         cex = 1.1, font = 2,
         col = if (abs(valor) > 0.65) "white" else "#172033")
  }
}
dev.off()

# ============================================================
# 4. CONCLUSIONES
# ============================================================
# Duplicados: se conservan los registros originales porque no
# existe un identificador que permita demostrar que las filas
# coincidentes corresponden al mismo vino o a errores de carga.
# Las diferencias de Kendall y de las ECDF son pequeñas; esto
# describe estabilidad, no demuestra equivalencia estadística.
#
# Variables: se estudian las 330 combinaciones y se comparan
# sus asociaciones por la media de las seis |tau| de Kendall.
# Aunque otro grupo alcanza la media más alta (0,387), se elige
# alcohol, density, fixed.acidity y pH (media 0,284) por su
# interpretación fisicoquímica y por incluir dependencias
# positivas, negativas y casi nulas. Este criterio descriptivo
# no garantiza por sí solo el mejor ajuste de las cópulas.
#
# La elección de distribuciones marginales y familias de cópulas
# corresponde a las etapas posteriores del proyecto.

cat("\n--- CONCLUSIONES ---\n")
cat("Se mantienen", nrow(wine), "observaciones originales.\n")
cat("La diferencia máxima absoluta entre correlaciones de Kendall es",
    sprintf("%.4f", max(dif_pares)), ".\n")
cat("La diferencia máxima entre ECDF es",
    sprintf("%.4f", max(diferencias_ecdf)), ".\n")
cat("Se seleccionan:", paste(seleccion, collapse = ", "), ".\n")
cat("Media de las seis correlaciones absolutas del grupo seleccionado:",
    sprintf("%.3f", media_seleccion), ".\n")
cat("Media del grupo con mayor asociación:",
    sprintf("%.3f", media_maxima), ".\n")
cat("Gráficos guardados en:", carpeta_figuras, "\n")
