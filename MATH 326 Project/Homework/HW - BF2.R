library(downloader)
library(tidyverse)
library(ggthemes)
library(foreign)
library(ggplot2)
library(ggrepel)
library(pander)
library(haven)
library(dplyr)
library(tidyr)
library(readr)
library(car)
library(DT)

wear <- read_csv("MATH 326 Project/data/wear.csv")

#wear_aov <- aov(data = wear, wear3 ~ filler * prop)
#summary(wear_aov)

interaction.plot(wear$prop, wear$filler, wear$wear3)
boxplot(data = wear, wear3 ~ prop)

wearint_aov <- aov(data = wear, wear3 ~ prop:filler)
summary(wearint_aov)

wearprop_aov <- aov(data = wear, wear3 ~ prop)
summary(wearprop_aov)


##

programmers <- read_csv("MATH 326 Project/data/programmers.csv")

Prog_aov <- aov(data = programmers, TimePredE ~ LgSysEx * YearsOfExp)
summary(Prog_aov)

interaction.plot(programmers$YearsOfExp, programmers$LgSysEx, programmers$TimePredE)

plot(Prog_aov, which = 1)
qqPlot(Prog_aov$residuals)

Prog_aov <- aov(data = programmers, TimePredE ~ LgSysEx)
summary(Prog_aov)

Prog_aov <- aov(data = programmers, TimePredE ~ YearsOfExp)
summary(Prog_aov)

Prog_aov <- aov(data = programmers, TimePredE ~ LgSysEx:YearsOfExp)
summary(Prog_aov)

##

