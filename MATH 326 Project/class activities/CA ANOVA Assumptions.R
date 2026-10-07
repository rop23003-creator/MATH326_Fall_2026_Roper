library(readr)
auxin <- read_csv("data/auxin.csv")
#View(auxin)

library(readr)
IVData <- read_csv("data/IVData.csv")
#View(IVData)

library(car)
library(ggplot)
library(mosaic)

IVAOV <- aov(data = IVData, Particles ~ Companies)
summary(IVAOV)

favstats(data = IVData, Particles ~ Companies)
stripchart(Particles ~ Companies)

par(mfrow = c(1,3))
plot(IVAOV, which = 1)
plot(IVAOV, which = 2)

qqPlot(IVAOV$residuals)

levene.Test(IVAOV)

##

AXaov <- aov(data= auxin, days ~ auxin)
summary(AXaov)

favstats(data = auxin, days ~ auxin)
stripchart()

par(mfrow = c(1,3))
plot(IVAOV, which = 1)
plot(IVAOV, which = 2)
hist(AXaov)