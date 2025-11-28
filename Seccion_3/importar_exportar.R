
# ===============================
# Importar y exportar datos en R
# ===============================

# Establecer el directorio de trabajo si es necesario
setwd("D:/Lay/Docencia/Open Webinars/Introducción a la programación en R/Bloque 2/MATERIALES/Seccion_3")

# ------------------------------------
# 1. Importar archivo CSV
# ------------------------------------
alumnos <- read.csv("alumnos.csv", encoding = "UTF-8")
print("Contenido de alumnos.csv:")
print(head(alumnos))

# Exportar CSV sin nombres de fila
write.csv(alumnos, "alumnos_exportado.csv", row.names = FALSE)
print("Archivo alumnos_exportado.csv generado.")

# ------------------------------------
# 2. Importar archivo Excel
# ------------------------------------
# Requiere instalación de paquetes: readxl y writexl
# install.packages("readxl")
# install.packages("writexl")

library(readxl)
library(writexl)

notas <- read_excel("notas_alumnos.xlsx", sheet = 1)
print("Contenido de notas_alumnos.xlsx:")
print(head(notas))

# Exportar a nuevo Excel
write_xlsx(notas, "notas_exportadas.xlsx")
print("Archivo notas_exportadas.xlsx generado.")

# ------------------------------------
# 3. Importar archivo TXT con tabulaciones
# ------------------------------------
estudiantes <- read.table("estudiantes.txt", sep = "\t", header = TRUE)
print("Contenido de estudiantes.txt:")
print(head(estudiantes))
