rm(list = ls())

library(e1071)
source("bayes_functions.R")

df <- na.omit(read.csv("ml_example.csv", sep = ";"))
features <- setdiff(names(df), "Class")   # numerical and categorical

set.seed(123)
split <- split.train.test(df, test.fraction = 0.2)
train <- split$TrainingData
test <- split$TestData

# No dummies and no standardization: naiveBayes() uses a Gaussian for
# the numerical features and a frequency table for the categorical ones
Class <- factor(train$Class)
model <- naiveBayes(train[, features], Class)
print(model$tables$A)                    # numerical: mean and sd
print(round(model$tables$D, 3))          # categorical: probabilities

predicted <- predict(model, test[, features])
print(table(Actual = test$Class, Predicted = predicted))
print(c(Training = accuracy(train$Class, predict(model, train[, features])),
        Test = accuracy(test$Class, predicted)))
