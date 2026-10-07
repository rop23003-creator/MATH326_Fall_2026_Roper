
library(readr)
library(tidyverse)
library(mosaic)

#Example

set.seed(4782055)
Store <- paste("Store", seq(1:96)) #"Paste" Takes to strings and making one string with it.
AvgFootTraffic <- c(floor(rnorm(48, mean=120, sd=7)), floor(rnorm(48, mean=160, sd=9))) #"floor" creates random points as intervals rounded down. "rnorm" creates a normal distribution with n points, n mean, and n slandered deviation. 
WindowTreatment <- rep(c("Current", "New"), each = 48, times = 1)

WindowDataBF1 <- tibble(Store, AvgFootTraffic, WindowTreatment)

favstats(WindowDataBF1$AvgFootTraffic)
favstats(WindowDataBF1$AvgFootTraffic ~ WindowDataBF1$WindowTreatment)
favstats(data = WindowDataBF1, AvgFootTraffic ~ WindowTreatment)
boxplot(data = WindowDataBF1, AvgFootTraffic ~ WindowTreatment)

windowaov <- aov(AvgFootTraffic ~ WindowTreatment, data = WindowDataBF1)
summary(windowaov)
dummy.coef(windowaov)

#Bonemineral

Bonemineral <- read.csv("../../MATH 326 Project/data/Bonemineral.csv")
View(Bonemineral)

favstats(Bonemineral$BMD)
favstats(Bonemineral$BMD ~ Bonemineral$Treatment)
favstats(data = Bonemineral, BMD ~ Treatment)
boxplot(data = Bonemineral, BMD ~ Treatment)

myaov <- aov(BMD ~ Treatment, data = Bonemineral, contrasts = list(Treatment = contr.sum))
summary(myaov)
dummy.coef(myaov)

#headinjury

headinjury <- read.csv("../../MATH 326 Project/data/headinjury.csv")
View(headinjury)

favstats(headinjury$HeadInjury)
favstats(headinjury$HeadInjury ~ headinjury$Type)
favstats(data = headinjury, HeadInjury ~ Type)
boxplot(data = headinjury, HeadInjury ~ Type)
