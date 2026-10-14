library(readr)
library(emmeans)

#Nicotine <- read_csv("data/Nicotine.csv")
#View(Nicotine)

#Nicoaov <- aov(Groups ~ Meconium, data = Nicotine)
#Nicomeans <- emmeans(Nicoaov, "1", infer = c(TRUE,TRUE))
#summary(Nicomeans)

#contrast_results <- contrasts(Nicomeans,list(Group1_v_Group2 = c(1,-1,0)))

#############################################################

WalkingBabies <- read_csv("data/WalkingBabies.csv")

WalkBaov <- aov(Group ~ Age, data = WalkingBabies)
WalkBmeans <- emmeans(WalkBaov, "Group", infer = c(TRUE,TRUE))

WalkBContrast_Results <- contrast(WalkBmeans,list(
  ESp_vs_SiW = c(1/2,-1/2,1/2,-1/2),
  SpW_vs_SiE = c(-1/2,-1/2,1/2,1/2),
  SP_vs_Other = c(-1/3,-1/3,1,-1/3)
))

WalkBContrast_Results
confint(WalkBContrast_Results)

# (n(n-1))/2 <- Multiple Comparisons Problem. This is why we need agjustments
