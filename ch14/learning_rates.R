rm(list = ls())

source("example_function.R")

gradient.descent <- function(start, learning.rate, n.steps) {
  theta <- start
  path <- start
  for (step in 1:n.steps) {
    theta <- theta - learning.rate * df.dx(theta)
    path <- c(path, theta)
  }
  return(path)
}

rates <- c(0.01, 0.04, 0.1)
titles <- c("Too small (0.01)", "Adequate (0.04)", "Too large (0.1)")
theta <- seq(-1, 1, by = 0.01)

old.par <- par(mfrow = c(1, 3))
for (k in 1:3) {
  path <- gradient.descent(0.2, rates[k], 10)
  plot(theta, f(theta), type = "l", lwd = 2, col = "dodgerblue3",
       xlab = "Parameter", ylab = "Error", main = titles[k])
  lines(path, f(path), type = "b", pch = 19, col = "orange")
  points(path[1], f(path[1]), pch = 19, cex = 1.5)    # starting point
}
par(old.par)
