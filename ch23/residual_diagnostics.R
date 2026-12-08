rm(list = ls())

source("regression_functions.R")

df <- read.csv("iris.csv", sep = ";")
set.seed(123)
split <- split.train.test(df, test.fraction = 0.2)
train <- split$TrainingData
fit <- lm(PetalLength ~ SepalLength, data = train)

# Residuals against fitted values, and their distribution; the y axis
# is extended upwards to leave room for the legend above the points
par(mfrow = c(1, 2))
y.range <- range(residuals(fit))
y.range[2] <- y.range[2] + 0.3 * diff(y.range)
plot(fitted(fit), residuals(fit), pch = 16,
     col = c("red", "darkgreen", "blue")[factor(train$Species)],
     xlab = "Fitted values", ylab = "Residuals", ylim = y.range,
     main = "Residuals vs fitted")
abline(h = 0, lty = 2)
legend("top", legend = levels(factor(train$Species)), horiz = TRUE,
       col = c("red", "darkgreen", "blue"), pch = 16, bty = "n", cex = 0.85)
qqnorm(residuals(fit), pch = 16, main = "Normal Q-Q plot of residuals")
qqline(residuals(fit), col = "red")
par(mfrow = c(1, 1))
