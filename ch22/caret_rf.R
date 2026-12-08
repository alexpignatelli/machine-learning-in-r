rm(list = ls())

library(caret)
source("caret_functions.R")

df <- to.factors(na.omit(read.csv("ml_example.csv", sep = ";")))

set.seed(123)
split <- split.train.test(df, test.fraction = 0.2)
train <- split$TrainingData
test <- split$TestData

# Random Forest: caret tunes mtry; ntree is passed on to randomForest()
fit <- train(Class ~ ., data = train, method = "rf", ntree = 500,
             tuneGrid = expand.grid(mtry = c(1, 2, 4, 7, 10)),
             trControl = trainControl(method = "cv", number = 5))
print(fit)

predicted <- predict(fit, newdata = test)
print(paste("Accuracy:", round(accuracy(test$Class, predicted), 3)))
print(varImp(fit))
