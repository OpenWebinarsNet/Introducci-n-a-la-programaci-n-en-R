#Regresion Lineal

#Paso 1: Crear un dataset de ejemplo

#Datos simulados
gasto_publicidad  <- c(100, 200, 300, 400, 500, 600, 700)
ventas  <- c(20,40,60,65,80,95,105)

#Crear el df
df <- data.frame(gasto_publicidad,ventas)

#Paso 2: Visualizar los datos
plot(
  df$gasto_publicidad, df$ventas,
  main ="Relación entre Gasto en Publicidad y Ventas",
  xlab = "Gasto en Publicidad ($)",
  ylab = "Ventas",
  pch = 19, col = "blue")

#Paso 3: Ajustar el modelo de regresion lineal
modelo <- lm(ventas ~ gasto_publicidad, data = df)
summary(modelo)
  
#Paso 4: Agregar la linea de regresion al grafico
abline(modelo, col = "red", lwd = 2)

#Paso 5: Usar el modelo para predicir
nuevos_datos <- data.frame(gasto_publicidad = c(750, 800))
predict(modelo, nuevos_datos)

#Visualizacion con ggoplot
library(ggplot2)

ggplot(df, aes(x = gasto_publicidad, y = ventas)) +
  geom_point(color = "blue", size = 3) +
  geom_smooth(method = "lm", se = FALSE, color = "red") +
  labs(title = "Regresión Lineal: Gasto en Publicidad vs Ventas",
       x = "Gasto en Publicidad ($)",
       y = "Ventas") +
  theme_minimal()
