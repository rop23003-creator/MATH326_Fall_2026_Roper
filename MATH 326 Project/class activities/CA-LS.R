library(readr)
library(tidyverse)
library(mosaic)
library(car)
library(stats)
library(DT)
library(pander)
library(emmeans)
library(ggplot2)
library(ggthemes)

## library(Applyr) ## <-- Function diagnose will give you the three diagnostic plots

Fuel <- read_csv("MATH 326 Project/data/Fuel-1.csv")
Fuel$driver <- factor(Fuel$driver) ## VERY IMPORTANT TO DO PRIOR TO ANALYSIS!!!!!

Fuel_AOV_LS <- aov(data = Fuel, mpg ~ driver + model + blend)
summary(Fuel_AOV_LS)

boxplot(data = Fuel, mpg ~ driver)
boxplot(data = Fuel, mpg ~ model)

par(mfrow=c(1,3))
plot(Fuel_AOV_LS,which=1:2)
plot(Fuel_AOV_LS$residuals)

Fuel_AOV_CB1 <- aov(data = Fuel, mpg ~ model + blend)
summary(Fuel_AOV_CB1)

Fuel_AOV_BF1 <- aov(data = Fuel, mpg ~ blend)
summary(Fuel_AOV_BF1)