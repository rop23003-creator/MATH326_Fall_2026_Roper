library(readr)
library(ggplot2)
library(tidyverse)
library(mosaic)
library(pander)
library(stats)
library(car)
DiabeticDogs <- read_csv("MATH 326 Project/data/DiabeticDogs.csv")
DiabeticDogs$Dog <- factor(DiabeticDogs$Dog)

# ==============================================================================

DiabeticDogs %>%
  ggplot() +
  geom_boxplot(aes(x = between_block, y = LacticAcid))

DiabeticDogs %>%
  ggplot() +
  geom_boxplot(aes(x = within_block, y = LacticAcid))

DiabeticDogs %>%
  ggplot() +
  geom_boxplot(aes(x = Dog, y = LacticAcid))

# ==============================================================================

favstats(LacticAcid ~ between_block, data = DiabeticDogs) %>%
  pander()

favstats(LacticAcid ~ within_block, data = DiabeticDogs) %>%
  pander()

favstats(LacticAcid ~ Dog, data = DiabeticDogs) %>%
  pander()

# ==============================================================================

DDog_AOV <- aov(data = DiabeticDogs, LacticAcid ~ between_block + Error(Dog) + 
                  within_block + between_block:within_block)
summary(DDog_AOV) %>%
  pander()

plot(DDog_AOV$Dog$fitted.values, DDog_AOV$Dog$residuals, 
     main = "Constant Variance Check", sub = "Checking Block", 
     ylab = "Residuals", xlab = "Fitted Values")
qqPlot(DDog_AOV$Dog$residuals)

plot(DDog_AOV$Within$fitted.values, DDog_AOV$Within$residuals, 
     main = "Constant Variance Check", sub = "Checking Block", 
     ylab = "Residuals", xlab = "Fitted Values")
qqPlot(DDog_AOV$Within$residuals)