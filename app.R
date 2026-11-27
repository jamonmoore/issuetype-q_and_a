library(shiny)

# Define UI for application
ui <- fluidPage(
  titlePanel("Issue Type Classifier"),
  
  sidebarLayout(
    sidebarPanel(
      # Questions
      h4("Answer the following questions:"),
      selectInput("scope", "Scope of Work:",
                  choices = c("Select One", "Enterprise Epic", "Epic", "Capability", "Feature", "Feature Enabler", "Improvement", "Automation", "Support/Maintenance")),
      numericInput("duration", "Duration (in weeks):", value = 0),
      selectInput("complexity", "Complexity:",
                  choices = c("Select One", "Low", "Medium", "High")),
      selectInput("impact", "Business Impact:",
                  choices = c("Select One", "Low", "Medium", "High")),
      selectInput("risk", "Risk Level:",
                  choices = c("Select One", "Low", "Medium", "High")),
      selectInput("alignment", "Stakeholder Alignment:",
                  choices = c("Select One", "Low", "Medium", "High")),
      selectInput("coordination", "Coordination:",
                  choices = c("Select One", "Low", "Medium", "High")),
      selectInput("value", "Business Value:",
                  choices = c("Select One", "Low", "Medium", "High")),
      
      actionButton("submit", "Submit")
    ),
    
    mainPanel(
      h4("Likelihood of Issue Type:"),
      textOutput("likelihood")
    )
  )
)

# Define server logic
server <- function(input, output) {
  
  # Function to calculate likelihood score
  calculate_likelihood <- function(scope, duration, complexity, impact, risk, alignment, coordination, value) {
    weights <- c(2, 1, 1, 1, 1, 1, 1, 1) # Adjust weights based on importance of questions
    
    # Mapping choices to numerical values
    scope_values <- c("Enterprise Epic" = 5, "Epic" = 4, "Capability" = 3, "Feature" = 2, "Feature Enabler" = 2, "Improvement" = 2, "Automation" = 2, "Support/Maintenance" = 1)
    complexity_values <- c("Low" = 1, "Medium" = 2, "High" = 3)
    impact_values <- c("Low" = 1, "Medium" = 2, "High" = 3)
    risk_values <- c("Low" = 1, "Medium" = 2, "High" = 3)
    alignment_values <- c("Low" = 1, "Medium" = 2, "High" = 3)
    coordination_values <- c("Low" = 1, "Medium" = 2, "High" = 3)
    value_values <- c("Low" = 1, "Medium" = 2, "High" = 3)
    
    # Calculate weighted sum
    score <- weights[1] * scope_values[scope] +
      weights[2] * duration +
      weights[3] * complexity_values[complexity] +
      weights[4] * impact_values[impact] +
      weights[5] * risk_values[risk] +
      weights[6] * alignment_values[alignment] +
      weights[7] * coordination_values[coordination] +
      weights[8] * value_values[value]
    
    # Normalize score to percentage
    likelihood <- round((score / sum(weights)) * 100, 2)
    
    return(likelihood)
  }
  
  # Event handler for submit button
  observeEvent(input$submit, {
    if(input$scope == "Select One" || input$complexity == "Select One" || input$impact == "Select One" || input$risk == "Select One" || input$alignment == "Select One" || input$coordination == "Select One" || input$value == "Select One") {
      output$likelihood <- renderText({
        "Please answer all questions."
      })
    } else {
      # Calculate likelihood score
      likelihood_score <- calculate_likelihood(input$scope, input$duration, input$complexity, input$impact, input$risk, input$alignment, input$coordination, input$value)
      
      # Output likelihood score
      output$likelihood <- renderText({
        paste("Likelihood of Issue Type:", likelihood_score, "%")
      })
    }
  })
}

# Run the application
shinyApp(ui = ui, server = server)
