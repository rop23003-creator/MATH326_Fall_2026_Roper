library(readr)
library(stats)
library(emmeans)
library(tidyverse)

headinjury_2 <- read_csv("data/headinjury-2.csv")

HI2aov <- aov(HeadInjury ~ Type, data = headinjury_2)
summary(HI2aov)

HI2means <- emmeans(HI2aov, "Type")

HI2Contrast_Results <- contrast(HI2means,
                                method = "pairwise",
                                adjust = "none"
)

HI2Contrast_Results_BON <- contrast(HI2means,
                                method = "pairwise",
                                adjust = "bon"
)

HI2Contrast_Results_SCF <- contrast(HI2means,
                                method = "pairwise",
                                adjust = "scheffe"
)

HI2Contrast_Results_TUK <- contrast(HI2means,
                                method = "pairwise",
                                adjust = "tukey"
)

HI2Contrast_Results
HI2Contrast_Results_BON
HI2Contrast_Results_SCF
HI2Contrast_Results_TUK

##############################################################

Cancer_for_HW <- read_csv("data/Cancer for HW.csv")

CancerHW <- Cancer_for_HW %>%
  mutate(logST = log(days))

CancerHWaov <- aov(logST ~ type, data = CancerHW)
summary(CancerHWaov)

CancerHWmeans <- emmeans(CancerHWaov, "type")

CancerHWContrast_Results_SCF <- contrast(CancerHWmeans,
                                    method = "pairwise",
                                    adjust = "scheffe"
)

CancerHWContrast_Results_SCF

CancerHWContrast_Results_BON <- contrast(CancerHWmeans,
                                         method = "pairwise",
                                         adjust = "bon"
)

CancerHWContrast_Results_BON

CancerHWContrast_Results_TUK <- contrast(CancerHWmeans,
                                    method = "pairwise",
                                    adjust = "tukey"
)

CancerHWContrast_Results_TUK

CancerHWContrast_Results <- contrast(CancerHWmeans,
                                method = "pairwise",
                                adjust = "none"
)

CancerHWContrast_Results

#bla - bro - col - kid - rec - sto

CancerHWContrast_Results2_FIS <- contrast(CancerHWmeans,
                                     list(
                                       Col_vs_rec = c(0,0,1,0,-1,0),
                                       kid_vs_bla = c(-1,0,0,1,0,0),
                                       bro_vs_others = c(-1/5,1,-1/5,-1/5,-1/5,-1/5)
                                     ),
                                     adjust = "none"
)

CancerHWContrast_Results2_FIS

CancerHWContrast_Results2_SCH <- contrast(CancerHWmeans,
                                          list(
                                            Col_vs_rec = c(0,0,1,0,-1,0),
                                            kid_vs_bla = c(-1,0,0,1,0,0),
                                            bro_vs_others = c(-1/5,1,-1/5,-1/5,-1/5,-1/5)
                                          ),
                                          adjust = "scheffe"
)

CancerHWContrast_Results2_SCH