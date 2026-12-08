rm(list = ls())

source("regression_functions.R")

df <- read.csv("iris.csv", sep = ";")
set.seed(123)
split <- split.train.test(df, test.fraction = 0.2)
train <- split$TrainingData
test <- split$TestData

# The formula built from the names of the variables
independent <- "SepalLength"
dependent <- "PetalLength"
the.formula <- as.formula(paste(dependent, "~", independent))
print(the.formula)

fit <- lm(the.formula, data = train)
print(summary(fit))

# RMSE on the training data (from the RSS) and on the test data
train.rmse <- sqrt(deviance(fit) / nrow(train))
test.rmse <- rmse(test[[dependent]], predict(fit, newdata = test))
print(round(c(TrainRMSE = train.rmse, TestRMSE = test.rmse), 3))

plot(train[[independent]], train[[dependent]], pch = 16, col = "blue",
     xlab = independent, ylab = dependent,
     main = "Petal length from sepal length")
points(test[[independent]], test[[dependent]], pch = 17, col = "orange")
abline(fit, col = "red", lwd = 2)
legend("topleft", legend = c("Training data", "Test data",
                             "Regression line"),
       col = c("blue", "orange", "red"), pch = c(16, 17, NA),
       lty = c(NA, NA, 1), lwd = 2, bty = "n")
