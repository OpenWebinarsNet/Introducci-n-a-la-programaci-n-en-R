library(shiny)

#Paso 1: Carga de librerias y datos
# Datos de ejemplo
gasto_publicidad <- c(100, 200, 300, 400, 500, 600, 700)
ventas <- c(20, 40, 60, 65, 80, 95, 105)
df <- data.frame(gasto_publicidad, ventas)

# Ajustar el modelo de regresión
modelo <- lm(ventas ~ gasto_publicidad, data = df)

#Paso 2: UI - Interfaz de usuario (front end)
ui <- fluidPage(
  titlePanel("Predicción de Ventas según Gasto en Publicidad"),
  
  sidebarLayout(
    sidebarPanel(
      sliderInput("gasto",
                  "Selecciona el gasto en publicidad:",
                  min = 100, max = 800, value = 400, step = 50)
    ),
    
    mainPanel(
      plotOutput("grafico"),
      verbatimTextOutput("prediccion")
    )
  )
)

#Paso 3: Server - Logica del backend
server <- function(input, output) {
  
  output$grafico <- renderPlot({
    plot(df$gasto_publicidad, df$ventas,
         main = "Regresión Lineal: Gasto vs Ventas",
         xlab = "Gasto en Publicidad ($)",
         ylab = "Ventas",
         pch = 19, col = "blue", xlim = c(0, 850), ylim = c(0, 120))
    abline(modelo, col = "red", lwd = 2)
    
    # Punto predicho
    puntos_nuevos <- data.frame(gasto_publicidad = input$gasto)
    puntos_ventas <- predict(modelo, puntos_nuevos)
    points(input$gasto, puntos_ventas, col = "darkgreen", pch = 19, cex = 2)
  })
  
  output$prediccion <- renderPrint({
    nuevos_datos <- data.frame(gasto_publicidad = input$gasto)
    prediccion <- predict(modelo, nuevos_datos)
    cat("Predicción de ventas para $", input$gasto, "en publicidad:", round(prediccion, 2), "unidades")
  })
}

shinyApp(ui = ui, server = server)
