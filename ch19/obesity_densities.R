rm(list = ls())

obesity <- read.csv("obesity.csv")
features <- c("BMI", "WaistCirc", "WaistHipRatio")
new <- c(BMI = 31, WaistCirc = 98, WaistHipRatio = 0.90)
colours <- c(Obese = "red", NotObese = "black")

# For each feature, the Gaussian of each class and the new person
par(mfrow = c(3, 1), mar = c(4, 4, 2, 1))
for (feature in features) {
  values <- obesity[[feature]]
  x <- seq(min(values), max(values), length.out = 400)
  curves <- sapply(names(colours), function(class) {
    v <- values[obesity$Outcome == class]
    dnorm(x, mean(v), sd(v))
  })
  matplot(x, curves, type = "l", lty = 1, lwd = 2, col = colours,
          ylim = c(0, 1.15 * max(curves)), xlab = feature,
          ylab = "Density", main = feature)
  abline(v = new[feature], lty = 2, col = "blue")
  legend("topright", legend = c("Obese", "Not obese", "New person"),
         col = c("red", "black", "blue"), lty = c(1, 1, 2), lwd = 2,
         bg = "white")
}
par(mfrow = c(1, 1))
