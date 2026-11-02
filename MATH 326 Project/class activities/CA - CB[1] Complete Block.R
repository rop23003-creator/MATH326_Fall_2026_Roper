# [CB[1]] ======================================================================
# 
# Nuisance Variable:
#
   # A variable that is measured and not controlled but it is an unwanted source 
   # of variation. It causes variation in the observations or the responsive 
   # variable. This has to be incorporated in the analysis or else it becomes 
   # unexplained variance - not measured or controlled. It is represented in our 
   # experiment. This shrinks the variance in the error term, shrinks the 
   #F-Statistic, and overall shrinks the p-value or our significance.
   # Alternatively, you can try to hold this variable constant if it is possible
   # - controlled and held constant. Also known as a confounding variable.
   # Blocking is what it is called for incorporation the nuisance Variable in 
   # the analysis.
   # Another way to account for this is to randomize the study.
   #
# THREE WAYS TO GET BLOCKS:
   #
   # Sorting -
   # 
   # Subdivide Experimental Materials  -
   # 
   # Reuse Experimental Units -
   #
# CB[1] MODEL:
   #
   # Obs = GM + BLOCKS + F1 + Residuals
   #
   # y_ij = /mu + /beta_i + /tao_j + /epsilon_ij
   # 
   # There is no interaction between BLOCKS and F1 so that is why it is different
   # from a BF[2] analysis.
   # BLOCKS are typically considered RANDOM.
   # Only have one measurement in each block level.
   #