rm(list = ls())

# Coefficients of A*x^2 + B*x + C = 0 (A must not be zero)
A <- 1
B <- -3
C <- 2

delta <- B^2 - 4 * A * C
solution.1 <- (-B - sqrt(delta)) / (2 * A)
solution.2 <- (-B + sqrt(delta)) / (2 * A)

print(paste("Solution 1 is:", solution.1))
print(paste("Solution 2 is:", solution.2))
