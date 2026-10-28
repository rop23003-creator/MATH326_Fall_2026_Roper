library(stats)
library(tidyverese)
library(pander)
library(readr)
library(car)
library(emmeans)
library(ggplot2)
library(mosaic)

# [Fixed Factors] ==============================================================

   # The levels for our treatment factor are the entire population of levels 
   # that we are interested in understanding.
   # Our conclusions will be made only about those levels!
   # Experimental factors are usually fixed!
   # All levels of the factor are tested!

   # H_0: a_A + a_B + a_C = 0

# [Random Factor] ==============================================================

   # Residuals are considered a random factor!
   # Blocks and Nuisance factors are also random!
   # Nested factors are also usually random!
   # The levels of a factor that we are testing are a randomly selected subset 
   # of possible levels.

   # H_0: \sigma_MEANS = 0

   # RULE:
      # EMS (Expected Mean Square) contains a term for the factor itself, plus a
      # term for each RANDOM, INSIDE factor!

# [Crossed Factors] ============================================================

   # Each level of one factor appears with each level of another factor.

# [Nested Factors] =============================================================

   # Levels of one factor are unique to each level of another factor.

# [Example] ====================================================================

   # "If two fixed factors interact then the interaction is fixed."
   # "If two random factors interact then the interaction is random."
   # "If one factor is fixed and the other random then the interact is mixed."

   # Depending on th scope of the problem, the levels we used are either being
   # looked at just as themselves will make the factor a fixed value but if you
   # are more looking at the general variability of a factor but are not too
   # interested in the actual factor levels themselves, and you randomly pick
   # which factor levels are represented out of a greater whole, then the factor 
   # is random.


