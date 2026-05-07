library(shiny)
library(carData)
library(ggplot2)

shinyServer(function(input, output) {

  df <- Davis
  df$wEng <- df$weight*2.205
  df$hEng <- df$height/2.54
  df$bmi <- 703*(df$wEng/(df$hEng^2)) 
  df <- df[df$height>140,]
  df$class <- cut(df$bmi, breaks = c(0, 18.5, 24.9,29.9,100), 
                  labels = c("Underweight","Healthy","Overweight","Obese"))
  
  
 
  bmi_value <- reactive({
    
    if(input$EorM){
      wt=input$wt
      ht=input$ht
     
    } else { 
      wt=input$wt*2.205
      ht=input$ht/2.54
     
    }
    
    #wt/((ht/100)^2)
    round(703*(wt/(ht^2)),2)
  })

  output$BMI <- renderText({
    bmi_value()
  })
  
  
  output$status <- renderText({
    # Use the stored calculation in a conditional statement
    if (bmi_value() < 18.5) {
      "Underweight"
    } else if (bmi_value() < 25) {
      "Healthy weight"
    } else if (bmi_value() < 30) {
      "Overweight"    
    }else {
      "Obese"
    }
  })
  
  output$plot1 <- renderPlot({
 

    if(input$EorM){
      iwt=input$wt
      iht=input$ht
      
    } else { 
      iwt=input$wt*2.205
      iht=input$ht/2.54
      
    }
    
    if(input$ClassOn){
      
      ggplot(df, aes(x = hEng, y = wEng, shape = class, color = class)) + 
        geom_point(size = 3) +
        labs(title = "Weight vs Height for Davis Data Set", 
             subtitle = "Red Dot Represents you", 
             caption = "Data Source: Davis, C. (1990) Body image and weight preoccupation") +
        labs(x = "Height(in)", y = "Weight(lb)")+
        annotate("point", x = iht, y = iwt, color = "red", size = 4)
      
    } else {
      
      ggplot(df, aes(x = hEng, y = wEng)) + 
        geom_point(size = 3) +
        labs(title = "Weight vs Height for Davis Data Set", 
             subtitle = "Red Dot Represents you", 
             caption = "Data Source: Davis, C. (1990) Body image and weight preoccupation") +
        labs(x = "Height(in)", y = "Weight(lb)")+
        annotate("point", x = iht, y = iwt, color = "red", size = 4)
    }
  })
})