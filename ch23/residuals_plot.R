rm(list = ls())

source("regression_data.R")

# Measured values, values computed by a line and residuals (one record
# in four, to keep the figure readable)
a <- 2.5
b <- 4
computed <- a * x + b
shown <- seq(1, 100, by = 4)
plot(x, y, pch = 16, col = "blue", xlab = "x", ylab = "y",
     main = "Measured and computed values")
abline(a = b, b = a, col = "red", lwd = 2)
segments(x[shown], y[shown], x[shown], computed[shown], col = "gray40")
points(x[shown], computed[shown], pch = 4, col = "red")
legend("topleft", legend = c("Measured value", "Computed value",
                             "Residual"),
       col = c("blue", "red", "gray40"), pch = c(16, 4, NA),
       lty = c(NA, NA, 1), bty = "n")
