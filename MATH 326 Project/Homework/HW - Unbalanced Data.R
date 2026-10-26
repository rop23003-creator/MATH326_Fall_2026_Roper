library(readr)
library(stats)
library(car)
library(tidyverse)
library(mosaic)
Cancer <- read_csv("data/Cancer.csv")

Cancer_aov <- aov(data = Cancer, days ~ gender * type)
summary(Cancer_aov)

qqPlot(Cancer_aov, ID = FALSE)
plot(Cancer_aov, which = 1)

Cancer_LogDays <- Cancer %>%
  mutate(days = log(days))

Cancer_aov_LD <- aov(data = Cancer_LogDays, days ~ gender * type)
summary(Cancer_aov_LD)

qqPlot(Cancer_aov_LD, ID = FALSE)
plot(Cancer_aov_LD, which = 1)

###

singerheights <- read_csv("data/singerheights.csv")

SingH_aov <- aov(data = singerheights, height ~ gender * part)
Anova(SingH_aov, type = 3)

qqPlot(SingH_aov, ID = FALSE)
plot(SingH_aov, which = 1)

SingH_LogH <- singerheights %>%
  mutate(height = log(height))

SingH_LogH_aov <- aov(data = SingH_LogH, height ~ gender * part)
Anova(SingH_LogH_aov, type = 3)

qqPlot(SingH_LogH_aov, ID = FALSE)
plot(SingH_LogH_aov, which = 1)