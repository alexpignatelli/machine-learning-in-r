rm(list = ls())

# A height of 190 cm in the population with mean 173 and sd 10
z <- (190 - 173) / 10
print(z)
# The same probability with the original Gaussian and with the
# standard one (mean 0 and sd 1, the default of pnorm)
print(c(Original = 1 - pnorm(190, 173, 10), Standard = 1 - pnorm(z)))

# Probability of falling within 1, 2 and 3 standard deviations
print(round(pnorm(1:3) - pnorm(-(1:3)), 3))
