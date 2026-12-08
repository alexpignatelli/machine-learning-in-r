rm(list = ls())

source("example_function.R")

x <- seq(-1, 1, by = 0.01)
plot(x, f(x), type = "l", lwd = 2, col = "dodgerblue3", ylim = c(-4, 6),
     xlab = "x", ylab = "f(x) and Df(x)", main = "A function and its derivative")
lines(x, df.dx(x), lwd = 2, col = "forestgreen")
abline(h = 0, col = "red", lty = 2)
legend("bottomright", legend = c("f(x)", "Df(x)", "zero"),
       col = c("dodgerblue3", "forestgreen", "red"), lty = c(1, 1, 2),
       lwd = c(2, 2, 1), bty = "n")
