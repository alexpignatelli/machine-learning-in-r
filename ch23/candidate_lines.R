rm(list = ls())

source("regression_data.R")

# The data and some candidate lines: which one describes them best?
plot(x, y, pch = 16, col = "blue", xlab = "x", ylab = "y",
     main = "Candidate lines")
slopes <- c(2, 2.5, 3.6, 1.2)
intercepts <- c(8, 2, 4, 6)
for (i in 1:4) {
  abline(a = intercepts[i], b = slopes[i], col = "green3", lwd = 1.5)
}
abline(lm(y ~ x), col = "red", lwd = 2.5)          # least squares line
legend("topleft", legend = c("Candidate lines", "Least squares line"),
       col = c("green3", "red"), lwd = c(1.5, 2.5), bty = "n")
