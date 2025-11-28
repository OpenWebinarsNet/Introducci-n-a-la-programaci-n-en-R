#Graficos basicos con R

#Datos de ejemplo
notas <-c(6, 7, 8, 6, 9, 5, 7, 8, 6, 9, 7, 8)
materias <-c("Matemática", "Física", "Historia", "Biología", "Química")
alumnos_por_materia <- c(20, 25, 18, 22, 24)

#Histograma
hist(
  notas,
  main = "Histograma de Notas",
  xlab = "Nota",
  ylab =  "Frecuencia",
  col = "lightblue",
  border = "black"
)

#Barras
barplot(
  alumnos_por_materia,
  main = "Alumnos x Materia",
  col = "orange",
  ylab = "Cantidad de Alumnos"
)

#Lineas
dias <- 1:7
temperaturas <- c(22, 24, 23, 26, 27, 25, 24)

plot(
  dias, temperaturas,
  type = "o",
  main = "Temperatura durante la semana",
  xlab = "Dia",
  ylab = "Temperatura en °C",
  col = "blue"
)

#Diagrama de caja
boxplot(
  notas,
  main = "Distribucion de notas",
  ylab = "Notas",
  col = "green"
)

#Intro a ggplot2

#Dataset simulado
library(ggplot2)

df <- data.frame(
  alumno = paste("Alumno", 1:12),
  nota = notas,
  genero = rep(c("Femenino", "Masculino"), each = 6)
)

#Histograma
ggplot(df, 
       aes(x = nota)) +
  geom_histogram(binwidth = 1, 
                 fill = "skyblue", 
                 color = "black") +
  labs(title = "Histograma de Notas", 
       x = "Nota", 
       y = "Frecuencia")

#Barras con ggplot

materia_df <- data.frame(
  materia = materias,
  alumnos = alumnos_por_materia
)

ggplot(materia_df, aes(x = materia, y = alumnos)) +
  geom_bar(stat = "identity", fill = "tomato") +
  labs(title = "Cantidad de alumnos por materia", y = "Alumnos", x = "Materia")

#Linea
clima <- data.frame(
  dia = 1:7,
  temperatura = temperaturas
)

ggplot(clima, aes(x = dia, y = temperatura)) +
  geom_line(color = "blue") +
  geom_point() +
  labs(title = "Temperatura semanal", x = "Día", y = "Temperatura (°C)")

#Diagrama de Caja y Bigote
ggplot(df, aes(y = nota)) +
  geom_boxplot(fill = "lightgreen") +
  labs(title = "Distribución de Notas", y = "Nota")

#Personalizacion con ggplot

#Colorear x grupo(genero)
ggplot(df, aes(x = genero, y = nota, fill = genero)) +
  geom_boxplot() +
  labs(title = "Notas por género", x = "Género", y = "Nota") +
  scale_fill_manual(values = c("Femenino" = "pink", "Masculino" = "lightblue"))

#Etiquetas + tema minimal
ggplot(materia_df, aes(x = materia, y = alumnos)) +
  geom_bar(stat = "identity", fill = "steelblue") +
  geom_text(aes(label = alumnos), vjust = -0.5, color = "black") +
  theme_minimal() +
  labs(title = "Cantidad de Alumnos por Materia", y = "Alumnos", x = "Materia")

#Usar un tema y modificar titulos
ggplot(df, aes(x = nota)) +
  geom_histogram(binwidth = 1, fill = "skyblue", color = "black") +
  theme_classic() +
  labs(title = "Histograma de Notas", subtitle = "Distribución de calificaciones",
       x = "Nota", y = "Frecuencia")

#Bonus Track - Plotly
library(plotly)

# Datos simples
df <- data.frame(
  x = c(1, 2, 3, 4, 5),
  y = c(10, 15, 13, 20, 18),
  nombre = c("A", "B", "C", "D", "E")
)

#Grafico de Dispersion
fig <- plot_ly(
  data = df,
  x = ~x,
  y = ~y,
  type = 'scatter',
  mode = 'markers+text',
  text = ~nombre,
  textposition = 'top center',
  marker = list(size = 10, color = 'rgba(93, 164, 214, 0.8)')
)

fig
