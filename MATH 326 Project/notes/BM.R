
#View(Bonemineral)

library(tidyverse)
library(ggplot2)
library(mosaic)
library(pander)
library(mosaic)

BoneAOV <- aov(Treatment~BMD,data = Bonemineral)

plot(BoneAOV$fittedvalues, BoneAOV$residuals)
plot(BoneAOV, which = 1)

qqplot(BoneAOV)

plot(BoneAOV$residuals)

library(readr)
Cancer <- read_csv("Cancer.csv")
#View(Cancer)

CancerAOV <- aov(data = Cancer, log(days) ~ type)
summary(CancerAOV)

plot(CancerAOV, which = 1:2)

plot(CancerAOV$fittedvalues, CancerAOV$residuals)

Cancer %>%
  group_by(type) %>%
  summarize(Mean = mean(log(days)), sd = sd(log(days)), sampleSize = n()) 

mean(log(Cancer$days))

5.69-5.450121
