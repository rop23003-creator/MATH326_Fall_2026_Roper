library(readr)
library(tidyverse)
library(ggplot2)
library(emmeans)
library(stats)
library(car)
library(pander)

BFSight <- read_csv("MATH 326 Project/data/BigfootSightingData-1.csv")

BFSight_AOV <- aov(data = BFSight, Sightings ~ Region + Terrain, contrasts = list(Region = contr.sum, Terrain = contr.sum))
summary(BFSight_AOV) %>%
  pander()

qqPlot(BFSight_AOV$residuals, id = FALSE)
plot(BFSight_AOV$residuals ~ BFSight_AOV$fitted.values)

BFSight_AOV2 <- aov(data = BFSight, Sightings ~ Terrain, contrasts = (Terrain = contr.sum))
summary(BFSight_AOV2) %>%
  pander()

qqPlot(BFSight_AOV2$residuals, id = FALSE)
plot(BFSight_AOV2$residuals ~ BFSight_AOV2$fitted.values)