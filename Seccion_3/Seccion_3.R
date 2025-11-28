#Vectores
notas <-c(7.5, 8.0, 9.0, 6.5)

length(notas) #Cantidad de elementos
notas[1:3] #Acceder a los 3 primeros elementos
notas[notas>=8] #Filtrar notas mayores o iguales a 8

#Operaciones vectoriales
notas + 1 
mean(notas)
max(notas)

#Matrices
matriz_edades <- matrix(c(20, 25, 30, 35, 40, 45), nrow = 2, byrow = TRUE)
matriz_edades
matriz_edades[2, 3] #Acceso: 2da fila, 3ra columna
rowSums(matriz_edades)  #Suma x filas
colMeans(matriz_edades) #Promedio por columnas

#Dataframes
estudiantes<-data.frame(
  nombre = c("Juan", "Lucía", "Pedro"),
  edad = c(21, 22, 23),
  carrera = c("Biología", "Ingeniería", "Historia"),
  promedio = c(8.5, 9.1, 6.8)
)

#Ver la estructura del objeto
str(estudiantes)
summary(estudiantes)

#Filtrado de datos
estudiantes[estudiantes$promedio > 8,]

#Seleccion de columnas
estudiantes[, c("nombre", "promedio")]

#Agregar columna booleana
estudiantes$aprobado <- estudiantes$promedio >= 7

#Factores en R
sexo <- factor(c("Mujer", "Hombre", "Mujer", "Mujer", "Hombre"))

#Niveles del factor
levels(sexo)

#Tabla de frecuencia
table(sexo)

#Reordenar niveles
sexo <- factor(sexo, levels = c("Hombre", "Mujer"))

#En un dataframe
df <- data.frame(
  nombre = c("Ana", "Juan", "Laura"),
  sexo = factor(c("Mujer", "Hombre", "Mujer"))
)

summary(df)

#Listas en R
mi_lista <-list(
  nombre = "Carlos",
  edad = 40,
  notas = c(8, 9, 10)
)

#Acceso a elementos
mi_lista$nombre
mi_lista[[3]] 

#Agregar un nuevo elemento a la lista
mi_lista$aprobado <- TRUE

#Recorrer la lista con la funcion lapply
lapply(mi_lista, class)

#Convertir una lista en DF
df<-as.data.frame(mi_lista)