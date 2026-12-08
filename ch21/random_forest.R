rm(list = ls())

library(randomForest)
source("forest_functions.R")

df <- to.factors(na.omit(read.csv("ml_example.csv", sep = ";")))
features <- setdiff(names(df), "Class")

set.seed(123)
split <- split.train.test(df, test.fraction = 0.2)
train <- split$TrainingData
test <- split$TestData

# 1000 trees; importance = TRUE also computes the permutation importance
forest <- randomForest(x = train[, features], y = train$Class,
                       ntree = 1000, importance = TRUE)
print(forest)

predicted <- predict(forest, test[, features])
print(table(Actual = test$Class, Predicted = predicted))
print(paste("Accuracy:", round(accuracy(test$Class, predicted), 3)))

print(round(importance(forest)[, c("MeanDecreaseAccuracy",
                                   "MeanDecreaseGini")], 1))
varImpPlot(forest, main = "Importance of the features")
