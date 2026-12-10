library(readr)
library(stats)
library(emmeans)
library(tidyverse)

IVData <- read_csv("MATH 326 Project/data/IVData.csv")
# View(IVData)

IVData %>%
  group_by(Companies) %>%
  summarise(mean(Particles))

205 - 397

IVaov <- aov(Particles ~ Companies, data = IVData)
IVmeans <- emmeans(IVaov, "Companies")

IVContrast_Results <- contrast(IVmeans, list(
  Abbot_vs_McGaw = c(1,0,-1),
  Cutter_vs_others = c(-(1/2),1,-(1/2))),
  adjust = "none"
)

IVContrast_Results
confint(IVContrast_Results)

##############################################

headinjury <- read_csv("data/headinjury.csv")

HIaov <- aov(HeadInjury ~ Type, data = headinjury)
HImeans <- emmeans(HIaov, "Type")

HIContrast_Results <- contrast(HImeans, list(
  PVM_vs_other = c(-(1/4),-(1/4),-(1/4),-(1/4),(1/3),(1/3),(1/3)),
  HaM_vs_LaC = c(-(1/2),(1/2),-(1/2),(1/2),0,0,0),
  Light_vs_others = c(-1,0,1,0,0,0,0)),
  adjust = "none"
)

HIContrast_Results
confint(HIContrast_Results)