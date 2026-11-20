library(readr)
library(ggplot2)
library(tidyverse)
library(mosaic)
library(pander)
library(stats)
library(car)
library(readr)
auxin <- read_csv("MATH 326 Project/data/auxin.csv")
auxin$plant <- factor(auxin$plant)

auxin_aov <- aov(data = auxin, days ~ auxin + Error(plant) + deblading + auxin:deblading)
summary(auxin_aov)

plot(auxin_aov$plant$fitted.values, auxin_aov$plant$residuals, 
     main = "Constant Variance Check", sub = "Checking Block", 
     ylab = "Residuals", xlab = "Fitted Values")
qqPlot(auxin_aov$plant$residuals)

plot(auxin_aov$Within$fitted.values, auxin_aov$Within$residuals, 
     main = "Constant Variance Check", sub = "Checking Block", 
     ylab = "Residuals", xlab = "Fitted Values")
qqPlot(auxin_aov$Within$residuals)