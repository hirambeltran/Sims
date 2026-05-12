
# instructions to deploy the app in GitHub
# https://docs.posit.co/connect-cloud/how-to/r/shiny-r.html
         
# setwd("E:/Dropbox/Hiram_BoxSync/Grants-extramural/R01-Dem models and DOHaD/Obesity-simulation/Comparing_sim_results_withNestor")


library(shiny)
library(ggplot2)
library(dplyr)
library(tidyverse)
library(haven)
library(labelled)
library(data.table)

# after checking that the app runs fine locally, then run the code below to create the file "manifest.json"
# the manifest file also goes in the same folder in GitHub with the app file
# VERY IMPORTANT: the file with the app must be named "app.R", otherwise the file is not published
  # rsconnect::writeManifest(
  #  appDir = getwd(),
  #   appFiles = c("app.R", "Nestor_sim_by_BMI.rds", "New_code_sim_by_BMI.rds"), # Add "data.csv" here if you have one!
  #   appPrimaryDoc = "app.R"
  # )
  # 

#df <- data.table(readRDS("sim5_by_bmi_am.rds"))
#df[ , Age:= as.numeric(sub("-.*", "", age)) ]
#df[age == "85+", Age:=85]

#df2 <- data.table(readRDS("Sim1"))
#df2[ , Age:= as.numeric(sub("-.*", "", age)) ]
#df2[age == "85+", Age:=85]

#saveRDS(df, file="Nestor_sim_by_BMI.rds")
#saveRDS(df2, file="New_code_sim_by_BMI.rds")

df <- data.table(readRDS("Nestor_sim_by_BMI.rds"))
df2 <- data.table(readRDS("New_code_sim_by_BMI.rds"))

#vars = c("simulation", "omega", "phi", "gxe", "fidelity", "a", "time", "age", "Age", "ov", "bmi", "sd_bmi", "prs", "sd_prs", "crs", "sd_crs")
#foo <- df[ ,..vars]
#foo2 <- df2[, ..vars]
# saveRDS(foo, file="Nestor_sim_by_BMI.rds")
# saveRDS(foo2, file="New_code_sim_by_BMI.rds")

# -------------------------------------------------------------------------
# UI
# -------------------------------------------------------------------------
ui <- fluidPage(
  titlePanel("Comparing results from simulation programs: black (Nestor), red (optimized program)"),
  
   tabsetPanel(
  #   tabPanel("Obesity prevalence by age group",
  #            fluidRow(
  #              column(width = 12,
  #                     wellPanel(
  #                       selectInput("omega", "Select omega:",
  #                                   choices  = sort(unique(df$omega)),
  #                                   selected = sort(unique(df$omega))),
  #                       selectInput("phi", "Select phi:",
  #                                   choices  = sort(unique(df$phi)),
  #                                   selected = sort(unique(df$phi))),
  #                       selectInput("fidelity", "Select fidelity:",
  #                                   choices  = sort(unique(df$fidelity)),
  #                                   selected = sort(unique(df$fidelity))),
  #                       selectInput("a", "Select number of peer-vertical mediators:",
  #                                   choices  = sort(unique(df$a)),
  #                                   selected = sort(unique(df$a))),
  #                       selectInput("gxe", "Select GXE:",
  #                                   choices  = sort(unique(df$gxe)),
  #                                   selected = sort(unique(df$gxe))),
  #                       helpText("NOTE: There are 5 values in each time-step corresponding to 5 simulated populations"),
  #                       #helpText("Each segment shows: min, mean, max across all HMD cohorts"),                        
  #                       #helpText("HMD countries: Denmark, France, Netherlands, Norway, UK, Sweden"),
  #                     )
  #              )
  #            ),
  #            fluidRow(
  #              column(width = 12,
  #                     plotOutput("ob", height = "1200px")
  #              )
  #            )
  #   ),    

    tabPanel("Overweight prevalence by age group",
             fluidRow(
               column(width = 12,
                      wellPanel(
                        selectInput("omega", "Select omega:",
                                    choices  = sort(unique(df$omega)),
                                    selected = sort(unique(df$omega))),
                        selectInput("phi", "Select phi:",
                                    choices  = sort(unique(df$phi)),
                                    selected = sort(unique(df$phi))),
                        selectInput("fidelity", "Select fidelity:",
                                    choices  = sort(unique(df$fidelity)),
                                    selected = sort(unique(df$fidelity))),
                        selectInput("a", "Select number of peer-vertical mediators:",
                                    choices  = sort(unique(df$a)),
                                    selected = sort(unique(df$a))),
                        selectInput("gxe", "Select GXE:",
                                    choices  = sort(unique(df$gxe)),
                                    selected = sort(unique(df$gxe))),
                        helpText("NOTE: There are 5 values in each time-step corresponding to 5 simulated populations"),
                        #helpText("Each segment shows: min, mean, max across all HMD cohorts"),                        
                        #helpText("HMD countries: Denmark, France, Netherlands, Norway, UK, Sweden"),
                      )
               )
             ),
             fluidRow(
               column(width = 12,
                      plotOutput("ov", height = "1200px")
               )
             )
    ),    
        
    tabPanel("Mean BMI by age group",
             fluidRow(
               column(width = 12,
                      wellPanel(
                        selectInput("omega", "Select omega:",
                                    choices  = sort(unique(df$omega)),
                                    selected = sort(unique(df$omega))),
                        selectInput("phi", "Select phi:",
                                    choices  = sort(unique(df$phi)),
                                    selected = sort(unique(df$phi))),
                        selectInput("fidelity", "Select fidelity:",
                                    choices  = sort(unique(df$fidelity)),
                                    selected = sort(unique(df$fidelity))),
                        selectInput("a", "Select number of peer-vertical mediators:",
                                    choices  = sort(unique(df$a)),
                                    selected = sort(unique(df$a))),
                        selectInput("gxe", "Select GXE:",
                                    choices  = sort(unique(df$gxe)),
                                    selected = sort(unique(df$gxe))),
                        helpText("NOTE: There are 5 values in each time-step corresponding to 5 simulated populations"),
                        #helpText("Each segment shows: min, mean, max across all HMD cohorts"),                        
                        #helpText("HMD countries: Denmark, France, Netherlands, Norway, UK, Sweden"),
                      )
               )
             ),
             fluidRow(
               column(width = 12,
                      plotOutput("bmi", height = "1200px")
               )
             )
    ),
    
    tabPanel("Std dev in BMI by age group",
             fluidRow(
               column(width = 12,
                      wellPanel(
                        selectInput("omega", "Select omega:",
                                    choices  = sort(unique(df$omega)),
                                    selected = sort(unique(df$omega))),
                        selectInput("phi", "Select phi:",
                                    choices  = sort(unique(df$phi)),
                                    selected = sort(unique(df$phi))),
                        selectInput("fidelity", "Select fidelity:",
                                    choices  = sort(unique(df$fidelity)),
                                    selected = sort(unique(df$fidelity))),
                        selectInput("a", "Select number of peer-vertical mediators:",
                                    choices  = sort(unique(df$a)),
                                    selected = sort(unique(df$a))),
                        selectInput("gxe", "Select GXE:",
                                    choices  = sort(unique(df$gxe)),
                                    selected = sort(unique(df$gxe))),
                        helpText("NOTE: There are 5 values in each time-step corresponding to 5 simulated populations"),
                        #helpText("Each segment shows: min, mean, max across all HMD cohorts"),                        
                        #helpText("HMD countries: Denmark, France, Netherlands, Norway, UK, Sweden"),
                      )
               )
             ),
             fluidRow(
               column(width = 12,
                      plotOutput("sd", height = "1200px")
               )
             )
    ),    
    
    tabPanel("Mean PRS by age group",
             fluidRow(
               column(width = 12,
                      wellPanel(
                        selectInput("omega", "Select omega:",
                                    choices  = sort(unique(df$omega)),
                                    selected = sort(unique(df$omega))),
                        selectInput("phi", "Select phi:",
                                    choices  = sort(unique(df$phi)),
                                    selected = sort(unique(df$phi))),
                        selectInput("fidelity", "Select fidelity:",
                                    choices  = sort(unique(df$fidelity)),
                                    selected = sort(unique(df$fidelity))),
                        selectInput("a", "Select number of peer-vertical mediators:",
                                    choices  = sort(unique(df$a)),
                                    selected = sort(unique(df$a))),
                        selectInput("gxe", "Select GXE:",
                                    choices  = sort(unique(df$gxe)),
                                    selected = sort(unique(df$gxe))),
                        helpText("NOTE: There are 5 values in each time-step corresponding to 5 simulated populations"),
                        #helpText("Each segment shows: min, mean, max across all HMD cohorts"),                        
                        #helpText("HMD countries: Denmark, France, Netherlands, Norway, UK, Sweden"),
                      )
               )
             ),
             fluidRow(
               column(width = 12,
                      plotOutput("prs", height = "1200px")
               )
             )
    ),
    
    tabPanel("Std dev in PRS by age group",
             fluidRow(
               column(width = 12,
                      wellPanel(
                        selectInput("omega", "Select omega:",
                                    choices  = sort(unique(df$omega)),
                                    selected = sort(unique(df$omega))),
                        selectInput("phi", "Select phi:",
                                    choices  = sort(unique(df$phi)),
                                    selected = sort(unique(df$phi))),
                        selectInput("fidelity", "Select fidelity:",
                                    choices  = sort(unique(df$fidelity)),
                                    selected = sort(unique(df$fidelity))),
                        selectInput("a", "Select number of peer-vertical mediators:",
                                    choices  = sort(unique(df$a)),
                                    selected = sort(unique(df$a))),
                        selectInput("gxe", "Select GXE:",
                                    choices  = sort(unique(df$gxe)),
                                    selected = sort(unique(df$gxe))),
                        helpText("NOTE: There are 5 values in each time-step corresponding to 5 simulated populations"),
                        #helpText("Each segment shows: min, mean, max across all HMD cohorts"),                        
                        #helpText("HMD countries: Denmark, France, Netherlands, Norway, UK, Sweden"),
                      )
               )
             ),
             fluidRow(
               column(width = 12,
                      plotOutput("sd_prs", height = "1200px")
               )
             )
    ),

    tabPanel("Mean CRS by age group",
             fluidRow(
               column(width = 12,
                      wellPanel(
                        selectInput("omega", "Select omega:",
                                    choices  = sort(unique(df$omega)),
                                    selected = sort(unique(df$omega))),
                        selectInput("phi", "Select phi:",
                                    choices  = sort(unique(df$phi)),
                                    selected = sort(unique(df$phi))),
                        selectInput("fidelity", "Select fidelity:",
                                    choices  = sort(unique(df$fidelity)),
                                    selected = sort(unique(df$fidelity))),
                        selectInput("a", "Select number of peer-vertical mediators:",
                                    choices  = sort(unique(df$a)),
                                    selected = sort(unique(df$a))),
                        selectInput("gxe", "Select GXE:",
                                    choices  = sort(unique(df$gxe)),
                                    selected = sort(unique(df$gxe))),
                        helpText("NOTE: There are 5 values in each time-step corresponding to 5 simulated populations"),
                        #helpText("Each segment shows: min, mean, max across all HMD cohorts"),                        
                        #helpText("HMD countries: Denmark, France, Netherlands, Norway, UK, Sweden"),
                      )
               )
             ),
             fluidRow(
               column(width = 12,
                      plotOutput("crs", height = "1200px")
               )
             )
    ),
    
    tabPanel("Std dev in CRS by age group",
             fluidRow(
               column(width = 12,
                      wellPanel(
                        selectInput("omega", "Select omega:",
                                    choices  = sort(unique(df$omega)),
                                    selected = sort(unique(df$omega))),
                        selectInput("phi", "Select phi:",
                                    choices  = sort(unique(df$phi)),
                                    selected = sort(unique(df$phi))),
                        selectInput("fidelity", "Select fidelity:",
                                    choices  = sort(unique(df$fidelity)),
                                    selected = sort(unique(df$fidelity))),
                        selectInput("a", "Select number of peer-vertical mediators:",
                                    choices  = sort(unique(df$a)),
                                    selected = sort(unique(df$a))),
                        selectInput("gxe", "Select GXE:",
                                    choices  = sort(unique(df$gxe)),
                                    selected = sort(unique(df$gxe))),
                        helpText("NOTE: There are 5 values in each time-step corresponding to 5 simulated populations"),
                        #helpText("Each segment shows: min, mean, max across all HMD cohorts"),                        
                        #helpText("HMD countries: Denmark, France, Netherlands, Norway, UK, Sweden"),
                      )
               )
             ),
             fluidRow(
               column(width = 12,
                      plotOutput("sd_crs", height = "1200px")
               )
             )
    )
    
  ) # end tabsetPanel
)

# -------------------------------------------------------------------------
# SERVER
# -------------------------------------------------------------------------
server <- function(input, output) {
  # output$ob <- renderPlot({
  #   sub <- df[df$omega == input$omega & df$phi == input$phi & df$fidelity == input$fidelity & df$a == input$a & df$gxe == input$gxe, ]
  #   sub2 <- df2[df2$omega == input$omega & df2$phi == input$phi & df2$fidelity == input$fidelity & df2$a == input$a & df2$gxe == input$gxe, ]
  #   validate(need(nrow(sub) > 0, "No data for selected country."))
  #   
  #   ggplot(sub, aes(x = as.numeric(time), y= ob)) + # , group = time, color =  time
  #     geom_point() +
  #     geom_point(data = sub2, aes(x =  as.numeric(time), y = ob), color = "red", shape = 8) +
  #     xlab("time") +
  #     ylab("Obesity prevalence") +
  #     facet_wrap( ~ reorder(age, Age), scales = "free", nrow = 6, ncol = 3) +
  #     theme_bw(base_size = 13) +
  #     theme(
  #       strip.background   = element_rect(fill = "#2c3e50"),
  #       strip.text         = element_text(color = "white", face = "bold", size = 20),
  #       # Increase font size for axis titles (labels)
  #       axis.title = element_text(size = 20, face = "bold"),        
  #       axis.text.y        = element_text(angle = 0,  size = 20),
  #       axis.text.x        = element_text(angle = 40, hjust = 1, size = 20),
  #       plot.title         = element_text(face = "bold", size = 15),
  #       # legend.position=c(0.12,0.9),
  #       legend.background=element_rect(fill="white"),legend.key.size = unit(1,"line"),
  #       legend.text=element_text(size=18),legend.title=element_text(size=18), 
  #       panel.grid.major.x = element_line(colour= "gray95",size=0.75) 
  #       # panel.grid.minor=element_blank(),panel.grid.major=
  #     )
  # })  
  
  output$ov <- renderPlot({
    sub <- df[df$omega == input$omega & df$phi == input$phi & df$fidelity == input$fidelity & df$a == input$a & df$gxe == input$gxe, ]
    sub2 <- df2[df2$omega == input$omega & df2$phi == input$phi & df2$fidelity == input$fidelity & df2$a == input$a & df2$gxe == input$gxe, ]
    validate(need(nrow(sub) > 0, "No data for selected country."))
    
    ggplot(sub, aes(x = as.numeric(time), y= ov)) + # , group = time, color =  time
      geom_point() +
      geom_point(data = sub2, aes(x =  as.numeric(time), y = ov), color = "red", shape = 8) +
      xlab("time") +
      ylab("Overweight prevalence") +
      facet_wrap( ~ reorder(age, Age), scales = "free", nrow = 6, ncol = 3) +
      theme_bw(base_size = 13) +
      theme(
        strip.background   = element_rect(fill = "#2c3e50"),
        strip.text         = element_text(color = "white", face = "bold", size = 20),
        # Increase font size for axis titles (labels)
        axis.title = element_text(size = 20, face = "bold"),        
        axis.text.y        = element_text(angle = 0,  size = 20),
        axis.text.x        = element_text(angle = 40, hjust = 1, size = 20),
        plot.title         = element_text(face = "bold", size = 15),
        # legend.position=c(0.12,0.9),
        legend.background=element_rect(fill="white"),legend.key.size = unit(1,"line"),
        legend.text=element_text(size=18),legend.title=element_text(size=18), 
        panel.grid.major.x = element_line(colour= "gray95",size=0.75) 
        # panel.grid.minor=element_blank(),panel.grid.major=
      )
  })   
  
  output$bmi <- renderPlot({
    sub <- df[df$omega == input$omega & df$phi == input$phi & df$fidelity == input$fidelity & df$a == input$a & df$gxe == input$gxe, ]
    sub2 <- df2[df2$omega == input$omega & df2$phi == input$phi & df2$fidelity == input$fidelity & df2$a == input$a & df2$gxe == input$gxe, ]
    validate(need(nrow(sub) > 0, "No data for selected country."))
   
    ggplot(sub, aes(x = as.numeric(time), y=bmi)) + # , group = time, color =  time
      geom_point() +
      geom_point(data = sub2, aes(x =  as.numeric(time), y=bmi), color = "red", shape = 8) +
      xlab("time") +
      ylab("mean BMI") +
      facet_wrap( ~ reorder(age, Age), scales = "free", nrow = 6, ncol = 3) +
      theme_bw(base_size = 13) +
      theme(
        strip.background   = element_rect(fill = "#2c3e50"),
        strip.text         = element_text(color = "white", face = "bold", size = 20),
        # Increase font size for axis titles (labels)
        axis.title = element_text(size = 20, face = "bold"),        
        axis.text.y        = element_text(angle = 0,  size = 20),
        axis.text.x        = element_text(angle = 40, hjust = 1, size = 20),
        plot.title         = element_text(face = "bold", size = 15),
        # legend.position=c(0.12,0.9),
        legend.background=element_rect(fill="white"),legend.key.size = unit(1,"line"),
        legend.text=element_text(size=18),legend.title=element_text(size=18), 
        panel.grid.major.x = element_line(colour= "gray95",size=0.75) 
        # panel.grid.minor=element_blank(),panel.grid.major=
      )
  })
  
  # 
  output$sd <- renderPlot({
    sub <- df[df$omega == input$omega & df$phi == input$phi & df$fidelity == input$fidelity & df$a == input$a & df$gxe == input$gxe, ]
    sub2 <- df2[df2$omega == input$omega & df2$phi == input$phi & df2$fidelity == input$fidelity & df2$a == input$a & df2$gxe == input$gxe, ]
    validate(need(nrow(sub) > 0, "No data for selected country."))
    
    ggplot(sub, aes(x = as.numeric(time), y=sd_bmi)) + # , group = time, color =  time
      geom_point() +
      geom_point(data = sub2, aes(x =  as.numeric(time), y=sd_bmi), color = "red", shape = 8) +
      xlab("time") +
      ylab("Standard Deviation of BMI") +
      facet_wrap( ~ reorder(age, Age), scales = "free", nrow = 6, ncol = 3) +
      theme_bw(base_size = 13) +
      theme(
        strip.background   = element_rect(fill = "#2c3e50"),
        strip.text         = element_text(color = "white", face = "bold", size = 20),
        # Increase font size for axis titles (labels)
        axis.title = element_text(size = 20, face = "bold"),        
        axis.text.y        = element_text(angle = 0,  size = 20),
        axis.text.x        = element_text(angle = 40, hjust = 1, size = 20),
        plot.title         = element_text(face = "bold", size = 15),
        # legend.position=c(0.12,0.9),
        legend.background=element_rect(fill="white"),legend.key.size = unit(1,"line"),
        legend.text=element_text(size=18),legend.title=element_text(size=18), 
        panel.grid.major.x = element_line(colour= "gray95",size=0.75) 
        # panel.grid.minor=element_blank(),panel.grid.major=
      )
  })
 
  output$prs <- renderPlot({
    sub <- df[df$omega == input$omega & df$phi == input$phi & df$fidelity == input$fidelity & df$a == input$a & df$gxe == input$gxe, ]
    sub2 <- df2[df2$omega == input$omega & df2$phi == input$phi & df2$fidelity == input$fidelity & df2$a == input$a & df2$gxe == input$gxe, ]
    validate(need(nrow(sub) > 0, "No data for selected country."))
    
    ggplot(sub, aes(x = as.numeric(time), y= prs)) + # , group = time, color =  time
      geom_point() +
      geom_point(data = sub2, aes(x =  as.numeric(time), y = prs), color = "red", shape = 8) +
      xlab("time") +
      ylab("Mean PRS") +
      facet_wrap( ~ reorder(age, Age), scales = "free", nrow = 6, ncol = 3) +
      theme_bw(base_size = 13) +
      theme(
        strip.background   = element_rect(fill = "#2c3e50"),
        strip.text         = element_text(color = "white", face = "bold", size = 20),
        # Increase font size for axis titles (labels)
        axis.title = element_text(size = 20, face = "bold"),        
        axis.text.y        = element_text(angle = 0,  size = 20),
        axis.text.x        = element_text(angle = 40, hjust = 1, size = 20),
        plot.title         = element_text(face = "bold", size = 15),
        # legend.position=c(0.12,0.9),
        legend.background=element_rect(fill="white"),legend.key.size = unit(1,"line"),
        legend.text=element_text(size=18),legend.title=element_text(size=18), 
        panel.grid.major.x = element_line(colour= "gray95",size=0.75) 
        # panel.grid.minor=element_blank(),panel.grid.major=
      )
  })

  output$sd_prs <- renderPlot({
    sub <- df[df$omega == input$omega & df$phi == input$phi & df$fidelity == input$fidelity & df$a == input$a & df$gxe == input$gxe, ]
    sub2 <- df2[df2$omega == input$omega & df2$phi == input$phi & df2$fidelity == input$fidelity & df2$a == input$a & df2$gxe == input$gxe, ]
    validate(need(nrow(sub) > 0, "No data for selected country."))
    
    ggplot(sub, aes(x = as.numeric(time), y= sd_prs)) + # , group = time, color =  time
      geom_point() +
      geom_point(data = sub2, aes(x =  as.numeric(time), y = sd_prs), color = "red", shape = 8) +
      xlab("time") +
      ylab("Std dev PRS") +
      facet_wrap( ~ reorder(age, Age), scales = "free", nrow = 6, ncol = 3) +
      theme_bw(base_size = 13) +
      theme(
        strip.background   = element_rect(fill = "#2c3e50"),
        strip.text         = element_text(color = "white", face = "bold", size = 20),
        # Increase font size for axis titles (labels)
        axis.title = element_text(size = 20, face = "bold"),        
        axis.text.y        = element_text(angle = 0,  size = 20),
        axis.text.x        = element_text(angle = 40, hjust = 1, size = 20),
        plot.title         = element_text(face = "bold", size = 15),
        # legend.position=c(0.12,0.9),
        legend.background=element_rect(fill="white"),legend.key.size = unit(1,"line"),
        legend.text=element_text(size=18),legend.title=element_text(size=18), 
        panel.grid.major.x = element_line(colour= "gray95",size=0.75) 
        # panel.grid.minor=element_blank(),panel.grid.major=
      )
  })  
  
  output$crs <- renderPlot({
    sub <- df[df$omega == input$omega & df$phi == input$phi & df$fidelity == input$fidelity & df$a == input$a & df$gxe == input$gxe, ]
    sub2 <- df2[df2$omega == input$omega & df2$phi == input$phi & df2$fidelity == input$fidelity & df2$a == input$a & df2$gxe == input$gxe, ]
    validate(need(nrow(sub) > 0, "No data for selected country."))
    
    ggplot(sub, aes(x = as.numeric(time), y= crs)) + # , group = time, color =  time
      geom_point() +
      geom_point(data = sub2, aes(x =  as.numeric(time), y = crs), color = "red", shape = 8) +
      xlab("time") +
      ylab("Mean CRS") +
      facet_wrap( ~ reorder(age, Age), scales = "free", nrow = 6, ncol = 3) +
      theme_bw(base_size = 13) +
      theme(
        strip.background   = element_rect(fill = "#2c3e50"),
        strip.text         = element_text(color = "white", face = "bold", size = 20),
        # Increase font size for axis titles (labels)
        axis.title = element_text(size = 20, face = "bold"),        
        axis.text.y        = element_text(angle = 0,  size = 20),
        axis.text.x        = element_text(angle = 40, hjust = 1, size = 20),
        plot.title         = element_text(face = "bold", size = 15),
        # legend.position=c(0.12,0.9),
        legend.background=element_rect(fill="white"),legend.key.size = unit(1,"line"),
        legend.text=element_text(size=18),legend.title=element_text(size=18), 
        panel.grid.major.x = element_line(colour= "gray95",size=0.75) 
        # panel.grid.minor=element_blank(),panel.grid.major=
      )
  })
  
  output$sd_crs <- renderPlot({
    sub <- df[df$omega == input$omega & df$phi == input$phi & df$fidelity == input$fidelity & df$a == input$a & df$gxe == input$gxe, ]
    sub2 <- df2[df2$omega == input$omega & df2$phi == input$phi & df2$fidelity == input$fidelity & df2$a == input$a & df2$gxe == input$gxe, ]
    validate(need(nrow(sub) > 0, "No data for selected country."))
    
    ggplot(sub, aes(x = as.numeric(time), y= sd_crs)) + # , group = time, color =  time
      geom_point() +
      geom_point(data = sub2, aes(x =  as.numeric(time), y = sd_crs), color = "red", shape = 8) +
      xlab("time") +
      ylab("Std dev CRS") +
      facet_wrap( ~ reorder(age, Age), scales = "free", nrow = 6, ncol = 3) +
      theme_bw(base_size = 13) +
      theme(
        strip.background   = element_rect(fill = "#2c3e50"),
        strip.text         = element_text(color = "white", face = "bold", size = 20),
        # Increase font size for axis titles (labels)
        axis.title = element_text(size = 20, face = "bold"),        
        axis.text.y        = element_text(angle = 0,  size = 20),
        axis.text.x        = element_text(angle = 40, hjust = 1, size = 20),
        plot.title         = element_text(face = "bold", size = 15),
        # legend.position=c(0.12,0.9),
        legend.background=element_rect(fill="white"),legend.key.size = unit(1,"line"),
        legend.text=element_text(size=18),legend.title=element_text(size=18), 
        panel.grid.major.x = element_line(colour= "gray95",size=0.75) 
        # panel.grid.minor=element_blank(),panel.grid.major=
      )
  })  
     
}

shinyApp(ui, server)

