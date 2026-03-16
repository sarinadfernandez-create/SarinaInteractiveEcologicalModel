
#Date Last Edited -- 03/05/2025
#Uploading libraries
library(shiny) 
library(ggplot2)
library(bslib)
library(shinyalert)
thematic::thematic_shiny(bg = "white", fg = "#0b3d91",font = "auto")

ui <-fluidPage(
  #adding a theme to the interface
  theme = bs_theme(
    bg = "white", fg = "#0b3d91", primary = "#FF3300", secondary = "#2ecc71",
    base_font = font_google("Inconsolata"),
    code_font = font_google("Space Mono"),
    heading_font = font_google("Inconsolata"),
    "font-size-base" = "0.7rem",
    "font-size-code" = "0.7rem",
    "font-size-heading" = "0.7rem"
  ), 
  sidebarLayout(
    sidebar=sidebarPanel(
      "Input Data",
      sliderInput("Prey1Initial", label = "Initial Population of Prey 1", min = 0, max = 180, value = 180), 
      sliderInput("Prey2Initial", label = "Initial Population of Prey 2", min = 0, max = 180, value = 180), 
      sliderInput("PredPopInitial", label = "Initial Population of Predator", min = 0, max = 4, value = 2),sliderInput("t", label = "Time", min = 0, max = 2000, value = 10, step = 1)),
  #I might want to consider adding in bounds that are dynamic ***
  mainPanel(navset_card_underline(#This is where I set up the tab format
    nav_panel( #This panel is where the plot is generated
      "Single Area Graphs",  # Set up shinyalert
      actionButton("preview", "Learn more"), # TO BE COMPLETED
      actionButton("capture", "capture"), "Plot", plotOutput("product")),
    nav_panel( #This panel is a WIP, planning on adding in a plot that has species movement
     
      "Multi-Area Graphs", actionButton("capturemulti", "capture"), 
      actionButton("preview2", "Learn more"), # TO BE COMPLETED
      splitLayout("Population A", "Population B"), splitLayout(plotOutput("product2"), plotOutput("product3")), splitLayout(plotOutput("product4"),plotOutput("product5"))),
    nav_panel(
      "Settings for Population A", 
      actionButton("preview3", "Learn more"), # TO BE COMPLETED
      splitLayout(sliderInput("KPrey1", label = "Carrying Capacity for Population of Prey 1", min = 300, max = 500, value = 400), 
                  sliderInput("KPrey2", label = "Carrying Capacity for Population of Prey 2", min = 300, max = 500, value = 400)), 
      splitLayout(sliderInput("RPrey1", label = "Intrinsic Growth Rate for Population 1", min = 0, max = 2, value = 1.14, step = .01),
                  sliderInput("RPrey2", label = "Intrinsic Growth Rate for Population 2", min = 0, max = 2, value = 1.05, step = .01)),
      splitLayout(sliderInput("alpha12", label = "alpha12", min = 0, max = 2, value = 0.7, step = .01),
                  sliderInput("alpha21", label = "alpha21", min = 0, max = 2, value = 0.8, step = .01)),
      splitLayout(sliderInput("PredA1", label = "Attack Rate on Species 1", min = 0, max = 1, value = .1, step = .1),
                  sliderInput("PredA2", label = "Attack Rate on Species 2", min = 0, max = 1, value = .1, step = .1)),
      splitLayout(sliderInput("PredC1", label = "Conversion Efficiency of Prey 1", min = 0, max = 1, value = .05, step = .01),
                  sliderInput("PredC2", label = "Conversion Efficiency of Prey 2", min = 0, max = 1, value = .05, step = .01)),
      sliderInput("InA", label = "Infected Individuals", min = 0, max = 10, value = 2, step = 1),
      sliderInput("PredS", label = "Predator Survival Rate", min = 0, max = 1, value = .6, step = .01)
    ),
    nav_panel(
      "Settings for Population B", 
      actionButton("preview4", "Learn more"), # TO BE COMPLETED
      splitLayout(sliderInput("BKPrey1", label = "Carrying Capacity for Population of Prey 1", min = 300, max = 500, value = 400), 
                  sliderInput("BKPrey2", label = "Carrying Capacity for Population of Prey 2", min = 300, max = 500, value = 400)), 
      splitLayout(sliderInput("BRPrey1", label = "Intrinsic Growth Rate for Population 1", min = 0, max = 2, value = 1.14, step = .01),
                  sliderInput("BRPrey2", label = "Intrinsic Growth Rate for Population 2", min = 0, max = 2, value = 1.05, step = .01)),
      splitLayout(sliderInput("Balpha12", label = "alpha12", min = 0, max = 2, value = 0.7, step = .01),
                  sliderInput("Balpha21", label = "alpha21", min = 0, max = 2, value = 0.8, step = .01)),
      splitLayout(sliderInput("BPredA1", label = "Attack Rate on Species 1", min = 0, max = 1, value = .1, step = .01),
                  sliderInput("BPredA2", label = "Attack Rate on Species 2", min = 0, max = 1, value = .1, step = .01)),
      splitLayout(sliderInput("BPredC1", label = "Conversion Efficiency of Prey 1", min = 0, max = 1, value = .05, step = .01),
                  sliderInput("BPredC2", label = "Conversion Efficiency of Prey 2", min = 0, max = 1, value = .05, step = .01)),
      sliderInput("InB", label = "Infected Individuals", min = 0, max = 10, value = 2, step = 1),
      sliderInput("BPredS", label = "Predator Survival Rate", min = 0, max = 1, value = .6, step = .01)
    ),
    nav_panel(
      "Immigration and Emmigration", 
      actionButton("preview5", "Learn more"), # TO BE COMPLETED
      splitLayout(sliderInput("Prey1A2B", label = "Prey 1:Immigration from A to B", min = 0, max = 1, value = 0.2, step =.01), 
                  sliderInput("Prey1B2A", label = "Prey 1:Immigration from B to A", min = 0, max = 1, value = 0.2, step =.01)),
      splitLayout(sliderInput("Prey2A2B", label = "Prey 2:Immigration from A to B", min = 0, max = 1, value = 0.2, step =.01), 
                  sliderInput("Prey2B2A", label = "Prey 2:Immigration from B to A", min = 0, max = 1, value = 0.2, step =.01)),
      splitLayout(sliderInput("PredA2B", label = "Predator:Immigration from A to B", min = 0, max = 1, value = 0.2, step =.01), 
                  sliderInput("PredB2A", label = "Predator:Immigration from B to A", min = 0, max = 1, value = 0.2, step =.01)),
    )))
  )
)

server <- function(input, output, session) {
  observeEvent(input$capture, {
    #Makes a data frame for all of the population datas. 
    PopulationData <- data.frame(Time = 1:input$t, P1 = rep(0, input$t), P2 = rep(0, input$t), P3 = rep(0, input$t))
    #Making vectors for the populations based on the initial population user entered and time span
    Prey1Pop <- rep(input$Prey1Initial, input$t)
    Prey2Pop <- rep(input$Prey2Initial, input$t)
    PredPop <- rep(input$PredPopInitial, input$t)
    
    #Generating stochasticity 
    #Should I add this for predator? Not sure since prey dynamics automatically impact predator
    P1lambda <- runif(n = input$t, min = input$RPrey1 - 0.04, max = input$RPrey1 + 0.04)
    P2lambda <- runif(n = input$t, min = input$RPrey2 - 0.04, max = input$RPrey2 + 0.04)
    BP1lambda <- runif(n = input$t, min = input$BRPrey1 - 0.04, max = input$BRPrey1 + 0.04)
    BP2lambda <- runif(n = input$t, min = input$BRPrey2 - 0.04, max = input$BRPrey2 + 0.04)
    
    #I am gonna set the growth rate to be consistently 2, and then figure out the death rate based on that.As we discussed, I am only going to make the disease impact one species, Prey 1
    
    
    #I also need to define starting values for S, I, and R prior to the for loop, and make the vectors, just like how I made the population vectors.
    
    for (i in 2:input$t) {
      #This is to make sure populations don't go below zero (although needs some further debugging, as it still goes below x-axis. Time lag)
      if (Prey1Pop[i]<=0){Prey1Pop[i]=0}
      else {
        Prey1Pop[i] <- ((Prey1Pop[i - 1] * (1 + P1lambda[i - 1]) * (1 - ((Prey1Pop[i - 1] + input$alpha12 * Prey2Pop[i - 1]) / input$KPrey1))) - input$PredA1 * PredPop[i - 1] * Prey1Pop[i - 1]) - input$Prey1A2B*Prey1Pop[i-1] + input$Prey1B2A*Prey1Pop[i-1]
      }
      if (Prey2Pop[i]<=0){Prey2Pop[i]=0}
      else{
        Prey2Pop[i] <- ((Prey2Pop[i - 1] * (1 + P2lambda[i - 1]) * (1 - ((Prey2Pop[i - 1] + input$alpha21 * Prey1Pop[i - 1]) / input$KPrey2))) - input$PredA2 * PredPop[i - 1] * Prey2Pop[i - 1]) - input$Prey2A2B*Prey2Pop[i-1] + input$Prey2B2A*Prey2Pop[i-1]
      }
      PredPop[i]  <- (input$PredS * PredPop[i - 1] + input$PredA1 * input$PredC1 * PredPop[i - 1] * Prey1Pop[i - 1] + input$PredA2 * input$PredC2 * PredPop[i - 1] * Prey2Pop[i - 1]) - input$PredB2A*PredPop[i-1] + input$PredA2B*PredPop[i-1]
    }
    
    PopulationData$P1 <- Prey1Pop
    PopulationData$P2 <- Prey2Pop
    PopulationData$P3 <- PredPop
    
    output$product <- renderPlot({
      ggplot(PopulationData, aes(x = Time)) +
        geom_line(aes(y = P1, colour = 'Prey1')) +
        geom_line(aes(y = P2, colour = 'Prey2')) +
        geom_line(aes(y = P3, colour = 'Predator')) +
        scale_colour_discrete(name = "Legend", labels = c("Predator Population", "Prey Population 1", "Prey Population 2")) +
        ylab("Population") +
        xlab("Time") +
        ggtitle("Population Growth")+
        theme(legend.position="bottom")+
        scale_color_manual(values = c(Prey1 = "pink", Prey2 = "slateblue",Predator="magenta"), name="")
    })
  })
  observeEvent(input$capturemulti, {
    PopulationDataMulti <- data.frame(Time = 1:input$t, AP1 = rep(0, input$t), AP2 = rep(0, input$t), AP3 = rep(0, input$t), BP1 = rep(0, input$t), BP2 = rep(0, input$t), BP3 = rep(0, input$t))
    APrey1Pop <- rep(input$Prey1Initial, input$t)
    APrey2Pop <- rep(input$Prey2Initial, input$t)
    APredPop <- rep(input$PredPopInitial, input$t)
    BPrey1Pop <- rep(input$Prey1Initial, input$t)
    BPrey2Pop <- rep(input$Prey2Initial, input$t)
    BPredPop <- rep(input$PredPopInitial, input$t)
    
    AInfected <- rep(input$InA, input$t) #FILL IN INFECTED VALUE AS USER SELECTED LATER
    ASusceptible <- rep((input$Prey1Initial-AInfected[1]), input$t)
    ARecovered <- rep(0, input$t)
    BInfected <- rep(input$InB, input$t) #FILL IN INFECTED VALUE AS USER SELECTED LATER
    BSusceptible <- rep((input$Prey1Initial-BInfected[1]), input$t)
    BRecovered <- rep(0, input$t)
    #Took this values from the website to make sure that they were ecologically relevant
    RecoveryRateParameter <- 0.1
    InfectionRateParameter <- 0.005
    AP1BirthRate <- (2)
    AP2BirthRate <- (2)
    BP1BirthRate <- (2)
    BP2BirthRate <- (2)
    AP1DeathRate <- (2-input$RPrey1)
    AP2DeathRate <- (2-input$RPrey2)
    BP1DeathRate <- (2-input$BRPrey1)
    BP2DeathRate <- (2-input$BRPrey1)
    
    AP1lambda <- runif(n = input$t, min = input$RPrey1 - 0.07, max = input$RPrey1 + 0.07)
    AP2lambda <- runif(n = input$t, min = input$RPrey2 - 0.07, max = input$RPrey2 + 0.07)
    BP1lambda <- runif(n = input$t, min = input$BRPrey1 - 0.07, max = input$BRPrey1 + 0.07)
    BP2lambda <- runif(n = input$t, min = input$BRPrey2 - 0.07, max = input$BRPrey2 + 0.07)
    
    for (i in 2:input$t) {
      #------------------Include if statements to prevent it from going under zero
      #This is to make sure populations don't go below zero (although needs some further debugging, as it still goes below x-axis. Time lag)
      if (APrey1Pop[i]<=0){APrey1Pop[i]=0}
      else {
        APrey1Pop[i] <- ((APrey1Pop[i - 1] * (1 + AP1lambda[i - 1]) * (1 - ((APrey1Pop[i - 1] + input$alpha12 * APrey2Pop[i - 1]) / input$KPrey1))) - input$PredA1 * APredPop[i - 1] * APrey1Pop[i - 1]) - input$Prey1A2B*APrey1Pop[i-1] + input$Prey1B2A*APrey1Pop[i-1]
      }
      if (APrey2Pop[i]<=0){APrey2Pop[i]=0}
      else {
        APrey2Pop[i] <- ((APrey2Pop[i - 1] * (1 + AP2lambda[i - 1]) * (1 - ((APrey2Pop[i - 1] + input$alpha21 * APrey1Pop[i - 1]) / input$KPrey2))) - input$PredA2 * APredPop[i - 1] * APrey2Pop[i - 1]) - input$Prey2A2B*APrey2Pop[i-1] + input$Prey2B2A*APrey2Pop[i-1]
      }
      if (APredPop[i]<=0){APredPop[i]=0}
      else {
        APredPop[i]  <- (input$PredS * APredPop[i - 1] + input$PredA1 * input$PredC1 * APredPop[i - 1] * APrey1Pop[i - 1] + input$PredA2 * input$PredC2 * APredPop[i - 1] * APrey2Pop[i - 1]) - input$PredA2B*APredPop[i-1] + input$PredB2A*APredPop[i-1]
      }
      if (BPrey1Pop[i]<=0){BPrey1Pop[i]=0}
      else {
        BPrey1Pop[i] <- ((BPrey1Pop[i - 1] * (1 + BP1lambda[i - 1]) * (1 - ((BPrey1Pop[i - 1] + input$Balpha12 * BPrey2Pop[i - 1]) / input$BKPrey1))) - input$PredA1 * BPredPop[i - 1] * BPrey1Pop[i - 1]) - input$Prey1B2A*APrey1Pop[i-1] + input$Prey1A2B*APrey1Pop[i-1]
      }
      if (BPrey1Pop[i]<=0){BPrey1Pop[i]=0}
      else {
        BPrey2Pop[i] <- ((BPrey2Pop[i - 1] * (1 + BP2lambda[i - 1]) * (1 - ((BPrey2Pop[i - 1] + input$Balpha21 * BPrey1Pop[i - 1]) / input$BKPrey2))) - input$PredA2 * BPredPop[i - 1] * BPrey2Pop[i - 1]) - input$Prey2B2A*APrey2Pop[i-1] + input$Prey2A2B*APrey2Pop[i-1]
      }
      if (BPredPop[i]<=0){BPredPop[i]=0}
      else {
        BPredPop[i]  <- (input$PredS * BPredPop[i - 1] + input$PredA1 * input$PredC1 * BPredPop[i - 1] * BPrey1Pop[i - 1] + input$PredA2 * input$PredC2 * BPredPop[i - 1] * BPrey2Pop[i - 1]) - input$PredB2A*APredPop[i-1] + input$PredA2B*APredPop[i-1]
      }
      #Susceptible
      ASusceptible[i] <- ASusceptible[i-1]-InfectionRateParameter*ASusceptible[i-1]*AInfected[i-1]-input$Prey1A2B*ASusceptible[i-1]+input$Prey1B2A*BSusceptible[i-1]#DONE
      #Infected
      AInfected[i]<- AInfected[i-1]+InfectionRateParameter*ASusceptible[i-1]*AInfected[i-1]-RecoveryRateParameter*AInfected[i-1]-input$Prey1A2B*AInfected[i-1]+input$Prey1B2A*BInfected[i-1]
      ARecovered[i]<-ARecovered[i-1]+RecoveryRateParameter*AInfected[i-1]-input$Prey1A2B*ARecovered[i-1]+input$Prey1B2A*BRecovered[i-1]
      
      BSusceptible[i] <- BSusceptible[i-1]-InfectionRateParameter*BSusceptible[i-1]*BInfected[i-1]-input$Prey1B2A*BSusceptible[i-1]+input$Prey1A2B*ASusceptible[i-1]#DONE
      #Infected
      BInfected[i]<- BInfected[i-1]+InfectionRateParameter*BSusceptible[i-1]*BInfected[i-1]-RecoveryRateParameter*BInfected[i-1]-input$Prey1B2A*BInfected[i-1]+input$Prey1A2B*AInfected[i-1]
      BRecovered[i]<-BRecovered[i-1]+RecoveryRateParameter*BInfected[i-1]-input$Prey1B2A*BRecovered[i-1]+input$Prey1A2B*ARecovered[i-1]
    }
    PopulationDataMulti$P1 <- APrey1Pop
    PopulationDataMulti$P2 <- APrey2Pop
    PopulationDataMulti$P3 <- APredPop
    PopulationDataMulti$P4 <- BPrey1Pop
    PopulationDataMulti$P5 <- BPrey2Pop
    PopulationDataMulti$P6 <- BPredPop
    PopulationDataMulti$AS <- ASusceptible
    PopulationDataMulti$AI <- AInfected
    PopulationDataMulti$AR <- ARecovered
    PopulationDataMulti$BS <- BSusceptible
    PopulationDataMulti$BI <- BInfected
    PopulationDataMulti$BR <- BRecovered
    output$product2 <- renderPlot({
      ggplot(PopulationDataMulti, aes(x = Time)) +
        geom_line(aes(y = P1, colour = 'Prey1')) +
        geom_line(aes(y = P2, colour = 'Prey2')) +
        geom_line(aes(y = P3, colour = 'Predator')) +
        ylab("Population") +
        xlab("Time") +
        ggtitle("Population Area 1")+
        theme(legend.position="bottom")+
        scale_color_manual(values = c(Prey1 = "pink", Prey2 = "slateblue",Predator="magenta"), name="")
    })
    output$product3 <- renderPlot({
      ggplot(PopulationDataMulti, aes(x = Time)) +
        geom_line(aes(y = P4, colour = 'Prey1')) +
        geom_line(aes(y = P5, colour = 'Prey2')) +
        geom_line(aes(y = P6, colour = 'Predator')) +
        ylab("Population") +
        xlab("Time") +
        ggtitle("Population Area 2")+
        theme(legend.position="bottom")+
        scale_color_manual(values = c(Prey1 = "pink", Prey2 = "slateblue",Predator="magenta"), name="")
    })
    output$product4 <- renderPlot({
      ggplot(PopulationDataMulti, aes(x = Time)) +
        geom_line(aes(y = AS, colour = "Susceptible")) +
        geom_line(aes(y = AI, colour = "Infected")) +
        geom_line(aes(y = AR, colour = "Recovered")) +
        ylab("Population") +
        xlab("Time") +
        ggtitle("SIR Model Area 1")+
        theme(legend.position="bottom")+
      scale_color_manual(values = c(Susceptible = "pink", Infected = "slateblue",Recovered="magenta"), name="")
    })
    output$product5 <- renderPlot({
      ggplot(PopulationDataMulti, aes(x = Time)) +
        geom_line(aes(y = BS, colour = "Susceptible")) +
        geom_line(aes(y = BI, colour = "Infected")) +
        geom_line(aes(y = BR, colour = "Recovered")) +
        ylab("Population") +
        xlab("Time") +
        ggtitle("SIR Model Area 2") +
        theme(legend.position="bottom")+
        scale_color_manual(values = c(Susceptible = "pink", Infected = "slateblue",Recovered="magenta"), name="")
    })
  }
  )
  observeEvent(input$preview, {
   shinyalert("Info","This page features a simple population graph displaying the dynamics of three species: two competing prey species and one predator. To model species interactions, I applied the Lotka-Volterra density-dependent (logarithmic) equations to represent competition between the two prey species, which rely on the same resources. For predator-prey interactions, I used a predator prey model to capture the relationship between the predator and each of its prey. You can adjust the starting populations of each species and the model’s duration using the sliding bars on the left. To view a basic logarithmic or predator-prey graph, simply set the predator or one of the prey species' initial populations to zero. For more customization options, explore the advanced settings under the Settings for Population A tab.", type = "info")
  })
  observeEvent(input$preview2, {
    shinyalert("Info","This page contains four different graphs. In this tab, I illustrate the relationship between two distinct land areas and the movement of individuals from the same three species—two prey and one predator—between them. Similar to the previous tab, each area supports its own population of these species. To further explore population movement, I also modeled the spread of disease using SIR models, which are displayed beneath each area's respective population graph. The disease, in this case, only affects prey 1. For customization, you can adjust species interactions in the Settings for Population A or Settings for Population B tabs. To modify migration dynamics, use the Immigration and Emigration tab to control the movement rates of each species.", type = "info")
  })
  observeEvent(input$preview3, {
    shinyalert("Info","On this page you can adjust the species dynamics of the individuals of each population in Area A. This is the area that is represented in the single area graph. Carrying capacity is the maximum number of individuals of a species that can survive based on the resources of the area. The intrinsic growth rate is the growth rate of the population by generation. Alpha12 is the effect of species 2 on the growth of species 1, and Alpha 21 is, in turn, the the effect of species 1 on the growth of species 2. The attack rate is the likelihood of a successful attack from a predator on a prey, and the conversion efficiency is the relationship between killed prey and new predators, so how many predators can be produced from the nutrition provided by one prey. The initial infected population is used for the SIR graph, and it purely marks the number of infected individuals of prey 1 that are infected at the start. Predator survival rate is the natural rate of death of the predators.", type = "info")
  })
  observeEvent(input$preview4, {
    shinyalert("Info","On this page you can adjust the species dynamics of the individuals of each population in Area B. Carrying capacity is the maximum number of individuals of a species that can survive based on the resources of the area. The intrinsic growth rate is the growth rate of the population by generation. Alpha12 is the effect of species 2 on the growth of species 1, and Alpha 21 is, in turn, the the effect of species 1 on the growth of species 2. The attack rate is the likelihood of a successful attack from a predator on a prey, and the conversion efficiency is the relationship between killed prey and new predators, so how many predators can be produced from the nutrition provided by one prey. The initial infected population is used for the SIR graph, and it purely marks the number of infected individuals of prey 1 that are infected at the start. Predator survival rate is the natural rate of death of the predators.", type = "info")
  })
  observeEvent(input$preview5, {
    shinyalert("Info","Here you can adjust the rates of each species moving from area A to area B or vice-versa.", type = "info")
  })
}

shinyApp(ui, server)