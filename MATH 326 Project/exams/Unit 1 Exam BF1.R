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
library(stats)
library(emmeans)

#pain_wide <- read_csv("MATH 326 Project/data/pain_wide.csv")

#PW_aov <- aov(data = pain_wide, )
#Summary(PW_aov)

pain_long <- read_csv("MATH 326 Project/data/pain_long.csv")

PL_aov <- aov(data = pain_long, pain ~ treatment)
summary(PL_aov)

Exam_1_Practice_Gratitude <- read_csv("MATH 326 Project/data/Exam_1_Practice_Gratitude.csv")

PG_aov <- aov(data = Exam_1_Practice_Gratitude, happiness ~ treatment)
summary(PG_aov)


par(mfrow = c(1,3))
plot(PG_aov, which = 1)
plot(PG_aov, which = 2)

PGmeans <- emmeans(PG_aov, "treatment")
PGContrast_Results <- contrast(PGmeans,list(
  G_vs_E = c(-1,1,0),
  G_vs_H = c(0,1,-1),
  E_vs_H = c(1,0,-1)),
  adjust = "bon"
)

PGContrast_Results
confint(PGContrast_Results)
