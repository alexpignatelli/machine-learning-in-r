rm(list = ls())

library(caret)
source("caret_functions.R")

df <- to.factors(na.omit(read.csv("ml_example.csv", sep = ";")))

set.seed(123)
split <- split.train.test(df, test.fraction = 0.2)
train <- split$TrainingData
test <- split$TestData

# How the hyperparameters are evaluated: 5-fold cross-validation
control <- trainControl(method = "cv", number = 5)

# kNN with k from 1 to 21; the standardization is part of the model
fit <- train(Class ~ ., data = train, method = "knn",
             preProcess = c("center", "scale"),
             tuneGrid = expand.grid(k = seq(1, 21, by = 2)),
             trControl = control)
print(fit)
plot(fit)

# The final model, trained on all the training data with the best k
predicted <- predict(fit, newdata = test)
print(table(Actual = test$Class, Predicted = predicted))
print(paste("Accuracy:", round(accuracy(test$Class, predicted), 3)))
