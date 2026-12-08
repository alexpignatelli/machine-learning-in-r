rm(list = ls())

A <- as.numeric(readline("Enter the quadratic coefficient: "))
B <- as.numeric(readline("Enter the linear coefficient: "))
C <- as.numeric(readline("Enter the constant term: "))

delta <- B^2 - 4 * A * C

if (delta >= 0) {
  solution.1 <- (-B - sqrt(delta)) / (2 * A)
  solution.2 <- (-B + sqrt(delta)) / (2 * A)
  print(paste("Solution 1 is:", solution.1))
  print(paste("Solution 2 is:", solution.2))
} else {
  print("The equation has no real solutions")
}
