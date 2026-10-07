library(readr)
library(emmeans)

Nicotine <- read_csv("data/Nicotine.csv")
#View(Nicotine)

Nicoaov <- aov(Groups ~ Meconium, data = Nicotine)
Nicomeans <- emmeans(Nicoaov, "1", infer = c(TRUE,TRUE))
summary(Nicomeans)

contrast_results <- contrasts(Nicomeans,list(Group1_v_Group2 = c(1,-1,0)))