# 1. CARGA Y EXPLORACIÓN INICIAL ----
setwd("D:/Lay/Docencia/Open Webinars/Introducción a la programación en R/Bloque 2/MATERIALES/Seccion_7")
ventas <- read.csv("ventas_negocio.csv", stringsAsFactors = FALSE)

str(ventas)
summary(ventas)

# 2. TRANSFORMACIÓN DE DATOS ----
ventas$fecha <- as.Date(ventas$fecha)
ventas$ingreso_total <- ventas$precio_unitario * ventas$cantidad
ventas$producto <- as.factor(ventas$producto)
ventas$categoria <- as.factor(ventas$categoria)

# ---------------------------
# 3. ANÁLISIS DESCRIPTIVO ----

# --- SOLUCIÓN R BASE ---
# Obtener primer día del mes
ventas$mes <- as.Date(format(ventas$fecha, "%Y-%m-01"))

# Ingresos mensuales
ingresos_mensuales_base <- aggregate(ingreso_total ~ mes, data = ventas, sum)
colnames(ingresos_mensuales_base)[2] <- "ingreso_mensual"

# Productos más vendidos
productos_totales_base <- aggregate(cantidad ~ producto, data = ventas, sum)
productos_totales_base <- productos_totales_base[order(productos_totales_base$cantidad, decreasing = TRUE), ]
productos_top_base <- head(productos_totales_base, 5)
colnames(productos_top_base)[2] <- "unidades_vendidas"

# Estadísticas descriptivas ingreso_total
summary(ventas$ingreso_total)
sd(ventas$ingreso_total)

# --- SOLUCIÓN CON dplyr ---
library(dplyr)
library(lubridate)

ingresos_mensuales_dplyr <- ventas %>%
  mutate(mes = floor_date(fecha, "month")) %>%
  group_by(mes) %>%
  summarise(ingreso_mensual = sum(ingreso_total))

productos_top_dplyr <- ventas %>%
  group_by(producto) %>%
  summarise(unidades_vendidas = sum(cantidad)) %>%
  arrange(desc(unidades_vendidas)) %>%
  slice_head(n = 5)

# 4. VISUALIZACIONES ----
library(ggplot2)

# Con ingresos y productos de la versión dplyr
ggplot(ingresos_mensuales_dplyr, aes(x = mes, y = ingreso_mensual)) +
  geom_line(color = "steelblue") +
  labs(title = "Ingresos Mensuales", x = "Mes", y = "Ingreso Total")

ggplot(productos_top_dplyr, aes(x = reorder(producto, unidades_vendidas), y = unidades_vendidas)) +
  geom_col(fill = "darkgreen") +
  coord_flip() +
  labs(title = "Top 5 Productos Más Vendidos", x = "Producto", y = "Unidades")

ggplot(ventas, aes(x = categoria, y = ingreso_total)) +
  geom_boxplot(fill = "lightblue") +
  labs(title = "Distribución del Ingreso por Categoría", x = "Categoría", y = "Ingreso Total")

# 5. MODELO PREDICTIVO SIMPLE ----
modelo <- lm(ingreso_total ~ cantidad + precio_unitario, data = ventas)
summary(modelo)

# 6. CONCLUSIONES ----
cat("Conclusiones:\n")
cat("1. Los ingresos mensuales muestran una tendencia creciente en el segundo semestre.\n")
cat("2. El producto más vendido fue", as.character(productos_top_dplyr$producto[1]), 
    "con", productos_top_dplyr$unidades_vendidas[1], "unidades.\n")
cat("3. La categoría 'Ropa' genera la mayor variabilidad en ingresos, según el boxplot.\n")
cat("4. El modelo de regresión muestra que tanto la cantidad como el precio influyen significativamente en el ingreso total.\n")
