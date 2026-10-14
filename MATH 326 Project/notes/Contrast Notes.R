library(readr)
library(stats)
library(DT)
library(emmeans)

headinjury_1 <- read_csv("data/headinjury-1.csv")

HI_aov <- aov(data = headinjury_1, HeadInjury ~ Type)
summary(HI_aov)
HI_means <- emmeans(HI_aov, "Type")

contrast_results <- contrast()
