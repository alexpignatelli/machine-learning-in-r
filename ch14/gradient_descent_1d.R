rm(list = ls())

source("example_function.R")

gradient.descent <- function(start, learning.rate, n.steps) {
  theta <- start
  path <- start
  for (step in 1:n.steps) {
    theta <- theta - learning.rate * df.dx(theta)   # the update rule
    path <- c(path, theta)
  }
  return(path)
}

for (learning.rate in c(0.01, 0.04, 0.1)) {
  path <- gradient.descent(start = 0.2, learning.rate, n.steps = 10)
  print(paste("Learning rate", learning.rate, ":"))
  print(round(path, 3))
}
