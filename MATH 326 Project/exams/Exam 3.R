#
# [Libraries] ==================================================================

library(readxl)
library(tidyverse)
library(stats)
library(car)
library(mosaic)
library(emmeans)
library(ggplot2)

# [Golf] =======================================================================
#
# Fertilizers -- 3 Types (A,B,C)
# Golf Greens
# Golf Courses -- 4
# Response = Chlorophyll

EXM_Golf <- read_excel("MATH 326 Project/exams/golf_Exam_3_practice-1.xlsx")

# View(golf_Exam_3_practice_1)

EXM_Golf$course <- factor(EXM_Golf$course)
EXM_Golf$fertilizer <- factor(EXM_Golf$fertilizer)

EXMgolf_aov <- aov(data = EXM_Golf, chlorophyll ~ course + fertilizer, contrasts = list(fertilizer = contr.sum, course = contr.sum))
summary(EXMgolf_aov)

dummy.coef(EXMgolf_aov)

qqPlot(EXMgolf_aov$residuals, id = FALSE)
plot(EXMgolf_aov$residuals ~ EXMgolf_aov$fitted.values)

# [Tires] ======================================================================
#
# Tires -- 4 Types (A,B,C,D)
# Car Type -- 2 Types (Heavy, Light) 2 EACH
# Locations - 4 Types (FL,BL,FR,BR)
# 1 Tire Each car
# Response = Tread

EXM_Tires <- read_excel("MATH 326 Project/exams/tire_sim-1.xlsx")

# View(EXM_Tires)

EXM_Tires$car_type <- factor(EXM_Tires$car_type)
EXM_Tires$car_id <- factor(EXM_Tires$car_id)
EXM_Tires$tire_type <- factor(EXM_Tires$tire_type)

EXMtires_AOV <- aov(data = EXM_Tires, tread ~ car_type + Error(car_id) + 
                  tire_type + car_type:tire_type)
summary(EXMtires_AOV)

plot(EXMtires_AOV$Within$fitted.values, EXMtires_AOV$Within$residuals, 
     main = "Constant Variance Check", sub = "Checking Block", 
     ylab = "Residuals", xlab = "Fitted Values")
qqPlot(EXMtires_AOV$Within$residuals)

# [Psychology] =================================================================

EXM_Depression <- read_excel("MATH 326 Project/exams/depression-1.xlsx")

# View(depression_1)

EXM_Depression$therapy <- factor(EXM_Depression$therapy)

ggplot(data = EXM_Depression, aes(x = initial, y = final, group = therapy, color = therapy)) +
  geom_point() +
  geom_smooth(method = "lm", formula = y~x, se = FALSE)

EXMdepression_lm <- lm(data = EXM_Depression, final ~ initial + therapy + initial:therapy,
              contrasts = list(therapy = contr.sum))
Anova(EXMdepression_lm, type = 3)
plot(EXMdepression_lm, which = 1)
qqPlot(EXMdepression_lm$residuals)

EXMdepression_lm2 <- lm(data = EXM_Depression, final ~ initial + therapy,
                       contrasts = list(therapy = contr.sum))
Anova(EXMdepression_lm2, type = 3)
plot(EXMdepression_lm2, which = 1)
qqPlot(EXMdepression_lm2$residuals)
