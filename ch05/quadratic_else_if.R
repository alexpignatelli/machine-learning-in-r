rm(list = ls())

A <- 1
B <- -2
C <- 1

delta <- B^2 - 4 * A * C

if (delta > 0) {
  solution.1 <- (-B - sqrt(delta)) / (2 * A)
  solution.2 <- (-B + sqrt(delta)) / (2 * A)
  print(paste("Two real solutions:", solution.1, "and", solution.2))
} else if (delta == 0) {
  solution <- -B / (2 * A)
  print(paste("Two coincident solutions:", solution))
} else {
  print("The equation has no real solutions")
}
