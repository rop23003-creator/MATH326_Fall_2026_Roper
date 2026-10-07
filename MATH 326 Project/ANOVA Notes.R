library(readr)
IVData <- read_csv("data/IVData.csv")
#View(IVData)

# y_ij = mu + alpha_i + E_ij

# Degrees of Freedom = Total numver of levels of that facor minus the sum of the degrees of freedom of all outside factors

# Effect Size = Factor Level Mean - The Sum of all other factor effects
