rm(list = ls())

source("regression_functions.R")

df <- read.csv("iris.csv", sep = ";")
set.seed(123)
split <- split.train.test(df, test.fraction = 0.2)
train <- split$TrainingData
test <- split$TestData

# Multiple regression: the predictors are separated by "+"
fit <- lm(PetalLength ~ SepalLength + PetalWidth + SepalWidth,
          data = train)
print(summary(fit))

predicted <- predict(fit, newdata = test)
print(round(c(TrainRMSE = sqrt(deviance(fit) / nrow(train)),
              TestRMSE = rmse(test$PetalLength, predicted)), 3))

# Bisector plot: observed against predicted values of the test set
plot(test$PetalLength, predicted, pch = 16, col = "blue",
     xlab = "Observed petal length", ylab = "Predicted petal length",
     main = "Bisector plot (test set)")
abline(a = 0, b = 1, col = "red", lwd = 2)
