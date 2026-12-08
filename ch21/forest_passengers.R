rm(list = ls())

library(randomForest)
source("forest_functions.R")

passengers <- read.passengers()
features <- c("Sex", "Class", "Embarked", "Age", "Fare")
set.seed(123)
split <- split.train.test(passengers, test.fraction = 0.2)
train <- split$TrainingData
test <- split$TestData

forest <- randomForest(x = train[, features], y = train$Survived,
                       ntree = 500)
print(forest)
print(paste("Accuracy on the test set:",
            round(accuracy(test$Survived,
                           predict(forest, test[, features])), 3)))
