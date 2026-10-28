library(tidyverse)
library(mosaic)
library(car)
library(stats)
library(emmeans)
library(readr)

ChemicalYield <- read_csv("data/ChemicalYield.csv")

CY_aov <- aov(data = ChemicalYield, Yield ~ Catalyst.Conc * Reagent * Stirring.Rate)
summary(CY_aov)

qqPlot(CY_aov, ID = FALSE)
plot(CY_aov, which = 1)