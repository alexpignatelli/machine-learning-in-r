rm(list = ls())

source("regression_data.R")
fit <- lm(y ~ x)

# New values of x: predict() wants a data frame with a column called
# like the independent variable of the model
new.x <- c(0, 5, 15)
new.data <- data.frame(x = new.x)
print(predict(fit, newdata = new.data))
print(predict(fit, newdata = new.data, interval = "confidence"))
print(predict(fit, newdata = new.data, interval = "prediction"))

# The two intervals from x = 5 to x = 20, beyond the data (x > 10)
grid <- data.frame(x = seq(5, 20, length.out = 200))
confidence <- predict(fit, newdata = grid, interval = "confidence")
prediction <- predict(fit, newdata = grid, interval = "prediction")
plot(x, y, pch = 16, col = "blue", xlim = c(5, 20),
     ylim = range(prediction), xlab = "x", ylab = "y",
     main = "Confidence and prediction intervals")
lines(grid$x, confidence[, "fit"], lwd = 2)
matlines(grid$x, confidence[, c("lwr", "upr")], col = "darkgreen",
         lty = 2, lwd = 1.5)
matlines(grid$x, prediction[, c("lwr", "upr")], col = "red", lty = 2,
         lwd = 1.5)
abline(v = 10, col = "gray50", lty = 3)
legend("topleft", legend = c("Regression line", "Confidence interval",
                             "Prediction interval"),
       col = c("black", "darkgreen", "red"), lty = c(1, 2, 2), lwd = 2,
       bty = "n")
