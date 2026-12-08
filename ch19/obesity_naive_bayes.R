rm(list = ls())

library(e1071)
source("bayes_functions.R")

obesity <- read.csv("obesity.csv")
features <- c("BMI", "WaistCirc", "WaistHipRatio")

set.seed(123)
split <- split.train.test(obesity, test.fraction = 0.2)
train <- split$TrainingData
test <- split$TestData

# Numerical features: one Gaussian for each feature and each class
Outcome <- factor(train$Outcome)
model <- naiveBayes(train[, features], Outcome)
print(model$tables$BMI)              # mean and standard deviation

predicted <- predict(model, test[, features])
print(table(Actual = test$Outcome, Predicted = predicted))
print(paste("Accuracy:", round(accuracy(test$Outcome, predicted), 3)))

new <- data.frame(BMI = 31, WaistCirc = 98, WaistHipRatio = 0.90)
print(round(predict(model, new, type = "raw"), 3))
