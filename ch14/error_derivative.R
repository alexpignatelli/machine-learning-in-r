rm(list = ls())

source("example_function.R")

# The same function, now read as the error as a function of a parameter
theta <- seq(-1, 1, by = 0.01)
plot(theta, f(theta), type = "l", lwd = 2, col = "dodgerblue3",
     ylim = c(-4, 9), xlab = "Parameter", ylab = "Error and its derivative",
     main = "Error and derivative of the error")
lines(theta, df.dx(theta), lwd = 2, col = "forestgreen")
abline(h = 0, col = "red", lty = 2)

# Current value of the parameter
current <- 0.2
segments(current, -4, current, df.dx(current), lty = 2)
points(current, f(current), pch = 19)
points(current, df.dx(current), pch = 19, col = "forestgreen")
arrows(current - 0.05, -2, current - 0.45, -2, lwd = 3, col = "orange",
       length = 0.12)
text(current + 0.02, -2, "direction of the change", pos = 4, cex = 0.8)
legend("topleft", legend = c("error", "derivative of the error"),
       col = c("dodgerblue3", "forestgreen"), lwd = 2, bty = "n")
