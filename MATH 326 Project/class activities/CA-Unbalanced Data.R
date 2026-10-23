library(readr)
library(tidyverse)
library(mosaic)
library(car)
library(emmeans)
library(pander)

Cancer <- read_csv("MATH 326 Project/data/Cancer.csv")

Cancer$gender <- as.factor(Cancer$gender)


favstats(data = Cancer, days ~ gender + type)


#Pay attention to the order an the output numbers
Cancer.aov <- aov(data = Cancer, days ~ gender * type, contrasts = list(gender = contr.sum, type = contr.sum))
summary(Cancer.aov)
Cancer.aov2 <- aov(data = Cancer, days ~ type * gender, contrasts = list(gender = contr.sum, type = contr.sum))
summary(Cancer.aov2)

#Notice how the numbers are the same no matter what order they are in - this is a Type III ANOVA
Anova(Cancer.aov, type = 3)
Anova(Cancer.aov2, type = 3)

##Practice

pigout <- read_csv("MATH 326 Project/data/pigout.csv")

pigout2 <- 

favstats(data = pigout, WeightGain ~ Antibiotics + B12)

aov <- (data = pigout, WeightGain ~ Antibiotics + B12)
