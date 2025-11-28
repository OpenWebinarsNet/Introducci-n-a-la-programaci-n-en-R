#Operadores aritmeticos

#Calculos generales
x <- 15
y <- 4

x + y
x - y
x * y
x / y 

x %/% y #Division entera

x^2 #Potencia

#Operadores logicos
# Comparaciones
x > y     # TRUE
x < y     # FALSE
x == 15   # TRUE
x != y    # TRUE

# Combinaciones lógicas
TRUE & FALSE    # FALSE (AND lógico)
TRUE | FALSE    # TRUE  (OR lógico)
!TRUE           # FALSE (NOT lógico)

# Evaluación de vectores lógicos
edades <- c(20, 25, 17, 30)
edades >= 18         # TRUE TRUE FALSE TRUE
edades[edades >= 18] # Filtra solo mayores de edad: 20 25 30

#Operadores de asignacion
# Asignación común
a <- 5
b = 10

# Asignación a nivel global (menos común, pero útil en funciones)
c <<- 15

# Asignación inversa (poco usada, pero válida)
20 -> d

d

#CONTROL DE FLUJO: IF, ELSE, FOR, WHILE, REPEAT
nota<-5
if(nota >= 6){
  print("Aprobado")
} else {
  print("Desaprobado")
}

#for
for(i in 1:5){
  print(paste("Iteracion",i))  
}

#while
contador<-1
while(contador<=3){
  print(contador)
  contador <- contador + 1
}

#repeat
x<-1
repeat{
 print(x)
 x <- x + 1
 if(x>3) break
}

#Funciones
my_function <- function() {
  print("Hello World!")
}

my_function() 


my_function <- function(fname) {
  paste(fname, "Griffin")
}

my_function("Peter")
my_function("Lois")
my_function("Stewie")

my_function <- function(fname, lname) {
  paste(fname, lname)
}

my_function("Peter", "Griffin")
my_function("Peter")

my_function <- function(country = "Norway") {
  paste("I am from", country)
}

my_function("Sweden")
my_function("India")
my_function() # will get the default value, which is Norway
my_function("USA")

my_function <- function(x) {
  return (5 * x)
}

print(my_function(3))
print(my_function(5))
print(my_function(9))

#Instalacion de paquetes a traves de codigo
install.packages("xxxx")

#Cargar el paquete
library(ggplot2)

#Usar una funcion del paquete
data(mpg)
head(mpg)
