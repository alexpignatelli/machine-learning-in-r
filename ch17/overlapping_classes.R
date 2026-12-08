rm(list = ls())

# Distribution of one feature in two classes (illustrative values)
x <- seq(120, 230, length.out = 500)
par(mfrow = c(1, 2))
plot(x, dnorm(x, 150, 5), type = "l", lwd = 3, col = "blue",
     xlab = "Feature", ylab = "Probability density",
     main = "Separated classes")
lines(x, dnorm(x, 185, 7), lwd = 3, col = "red")
legend("topright", legend = c("Class A", "Class B"),
       col = c("blue", "red"), lwd = 3)
plot(x, dnorm(x, 170, 7.5), type = "l", lwd = 3, col = "blue",
     ylim = c(0, 0.08), xlab = "Feature", ylab = "Probability density",
     main = "Overlapping classes")
lines(x, dnorm(x, 185, 7.5), lwd = 3, col = "red")
legend("topright", legend = c("Class A", "Class B"),
       col = c("blue", "red"), lwd = 3)
par(mfrow = c(1, 1))
