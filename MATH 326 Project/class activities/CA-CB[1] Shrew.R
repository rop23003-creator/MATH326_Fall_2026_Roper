library(readr)
library(tidyverse)
library(car)
library(stats)
library(emmeans)
library(ggplot2)
library(pander)

Shrew <- read_csv("MATH 326 Project/data/Shrew.csv")

Shrew$Shrew <- factor(Shrew$Shrew)

stripchart(data = Shrew, HeartRate ~ Shrew, vertical = TRUE)
stripchart(data = Shrew, HeartRate ~ Sleep, vertical = TRUE)

# contrasts = list(Shrew = contr.sum, Sleep = contr.sum - This helps us calculate
# the effects of our Blocks and Treatment Factors.

shrew_aov <- aov(data = Shrew, HeartRate ~ Shrew + Sleep, contrasts = list(Shrew = contr.sum, Sleep = contr.sum))
summary(shrew_aov) %>%
  pander()

# This will show you the coefficients or effect sizes of your ANOVA Model

dummy.coef(shrew_aov)

# We need to pay attention to these effects sizes because they help us figure out
# what is actually happening in the real world.

qqPlot(shrew_aov$residuals, id = FALSE)
plot(shrew_aov, which = 1)

# When doing ANOVA, do NOT look at the red line in the RvF plot - that is used in
# a Regression Model. ALTERNATIVLY, Use THIS!

plot(shrew_aov$residuals ~ shrew_aov$fitted.values)

# The Levene Test will not work with this model because it requires an interaction
# term

# Here is our BF[1] without the block

shrew_aov_BF1 <- aov(data = Shrew, HeartRate ~ Sleep, contrasts = list(Shrew = contr.sum))
summary(shrew_aov_BF1) %>%
  pander()

