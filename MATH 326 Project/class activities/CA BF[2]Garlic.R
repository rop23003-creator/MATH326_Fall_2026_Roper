library(readr)
library(tidyverse)
library(mosaic)
library(emmeans)
library(pander)
library(car)
library(ggplot2)

Garlic <- read_csv("MATH 326 Project/data/garlic_bulb_mass (2).csv")

##Variety ANOVA
GarVar_aov <- aov(data = Garlic, bulb_mass_g ~ variety)
summary(GarVar_aov) %>%
  pander()
stripchart(data = Garlic, bulb_mass_g ~ variety, pch = 16, vertical = TRUE)

##Sun ANOVA
GarSun_aov <- aov(data = Garlic, bulb_mass_g ~ sun_exposure)
summary(GarSun_aov) %>%
  pander()
stripchart(data = Garlic, bulb_mass_g ~ sun_exposure, pch = 16, vertical = TRUE)

##Interaction ANOVA Two-Way 
GarVSInt_aov <- aov(data = Garlic, bulb_mass_g ~ variety + sun_exposure)
favstats(data = Garlic, bulb_mass_g ~ variety + sun_exposure) %>%
  pander()
summary(GarVSInt_aov) %>%
  pander()

interaction.plot(Garlic$bulb_mass_g,Garlic$sun_exposure,Garlic$variety,
                 ylab = "Garlic Bulb Mass (grams)",
                 xlab = "Variety",
                 main = "Garlic Bulb Size",
                 trace.label = "Sun Exposure",
                 type = 'b',
                 pch = 16,
                 lty = 1,
                 col = c("red","orange","darkgreen"))


xyplot(bulb_mass_g ~ factor(variety), data = Garlic, groups = sun_exposure , type = c("p","a"), auto.key = list(corner=c(1,1)))

##Interaction ANOVA Two-Way Model
GarVS2_aov <- aov(data = Garlic, bulb_mass_g ~ variety + sun_exposure + variety:sun_exposure)
summary(GarVS2_aov) %>%
  pander()

