library(shiny)

shinyUI(fluidPage(
  titlePanel("Finding Your BMI"),
  sidebarLayout(
    sidebarPanel(
      h4("Use lb/in or kg/cm"),
      numericInput('wt', 'What is your weight', 0, min = 0, max = 300, step = 1),
      numericInput('ht', 'What is your height', 1, min = 1, max = 250, step = 1),
      checkboxInput("EorM", "English (lb/inches)", value = TRUE),
      checkboxInput("ClassOn", "Show BMI on plot", value = FALSE),
      submitButton("Submit")
    ),
    mainPanel(
      plotOutput("plot1"),
      h3("Your BMI"),
      textOutput("BMI"),
      h3("Your Status"),
      textOutput("status")
    )
  )
))
    
    


