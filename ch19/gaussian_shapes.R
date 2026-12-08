rm(list = ls())

x <- seq(-10, 10, length.out = 400)
colours <- c("steelblue", "darkgreen", "red")
par(mfrow = c(1, 2))

# Same mean, different standard deviations
plot(NA, xlim = c(-10, 10), ylim = c(0, 0.6), xlab = "x",
     ylab = "Probability density", main = "Changing the standard deviation")
for (i in 1:3) {
  lines(x, dnorm(x, 0, c(1, 2, 4)[i]), lwd = 2, col = colours[i])
}
legend("topright", legend = paste("sd =", c(1, 2, 4)), col = colours,
       lwd = 2)

# Same standard deviation, different means
plot(NA, xlim = c(-10, 10), ylim = c(0, 0.6), xlab = "x",
     ylab = "Probability density", main = "Changing the mean")
for (i in 1:3) {
  lines(x, dnorm(x, c(-3, 0, 3)[i], 1), lwd = 2, col = colours[i])
}
legend("topright", legend = paste("mean =", c(-3, 0, 3)), col = colours,
       lwd = 2)
par(mfrow = c(1, 1))
