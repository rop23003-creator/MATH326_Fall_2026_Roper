library(readr)
library(car)
library(tidyverse)
library(ggplot2)
library(stats)
library(emmeans)
library(pander)

# ==============================================================================

Math <- read_csv("MATH 326 Project/data/Math.csv")

ggplot(data = Math, aes(x = ConfidenceRatingMean, y = Score, group = Gender, color = Gender)) +
  geom_point() +
  geom_smooth(method = "lm", formula = y~x, se = FALSE)

math_lm <- lm(data = Math, Score ~ ConfidenceRatingMean + Gender + ConfidenceRatingMean:Gender,
              contrasts = list(Gender = contr.sum))
Anova(math_lm, type = 3) %>% pander()
plot(math_lm, which = 1)
qqPlot(math_lm$residuals)

math_lm2 <- lm(data = Math, Score ~ ConfidenceRatingMean + Gender,
               contrasts = list(Gender = contr.sum))
Anova(math_lm2, type = 3) %>% pander()
plot(math_lm2, which = 1)
qqPlot(math_lm2$residuals)
b <- coef(math_lm2)
b

# ==============================================================================

handwash <- read_csv("MATH 326 Project/data/handwash.csv")

# CFUAfter <- Response
# Cleanser <- Treatment
# CFUBefore <- Nuisance Factor
# Level <-

handwash_lm <- lm(CFUAfter ~ CFUBefore + Cleanser + CFUBefore:Cleanser, 
              data = handwash, 
              contrasts = list(Cleanser = contr.sum))

Anova(handwash_lm, type = 3) %>% pander ()
plot(handwash_lm, which = 1)
qqPlot(handwash_lm$residuals)

handwash_lm2 <- lm(CFUAfter ~ CFUBefore + Cleanser, 
                  data = handwash, 
                  contrasts = list(Cleanser = contr.sum))

Anova(handwash_lm2, type = 3) %>% pander ()
plot(handwash_lm2, which = 1)
qqPlot(handwash_lm2$residuals)
b2 <- coef(handwash_lm2)
b2

handwash %>%
  ggplot(aes(x = CFUBefore, y = CFUAfter, color = Cleanser)) +
  geom_point() +
  geom_smooth(method = "lm", formula = y~x, se = FALSE)
