nombre <- "Layla"
nombre1 = "Layla"

nombre1
print(nombre)

#ESTO ES UN COMENTARIO

#Tipos de Datos

#Numeric
x <-3.14

#Integer
x<-5L

#String
x<-"Hola"

#Booleanos / Binarios
x <- TRUE
y<-FALSE

#Factor
x<-factor(c("rojo","azul","rojo"))

#Tipos de Estructuras de Datos en R

#Vectores
v <- c(FALSE, TRUE, TRUE)

#Matrices
m <- matrix(1:6, nrow=3)
m

#Listas
persona <- list(nombre="Ana", edad=30)

#Dataframe
df <- data.frame(nombre=c("Ana", "Luis"), edad=c(30, 25))

#Validacion de tipos de datos
class(x)
typeof(x)

