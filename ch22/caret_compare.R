rm(list = ls())

library(caret)
source("caret_functions.R")

df <- to.factors(na.omit(read.csv("ml_example.csv", sep = ";")))

set.seed(123)
split <- split.train.test(df, test.fraction = 0.2)
train <- split$TrainingData
test <- split$TestData

# The same 5 folds for all the methods, so the comparison is fair
folds <- createFolds(train$Class, k = 5, returnTrain = TRUE)
control <- trainControl(method = "cv", index = folds)

# Four methods with the same instruction; tuneLength = 5 asks caret to
# try 5 values of each hyperparameter, chosen by caret itself
methods <- c("knn", "rpart", "rf", "svmRadial")
fits <- list()
for (method in methods) {
  fits[[method]] <- train(Class ~ ., data = train, method = method,
                          preProcess = c("center", "scale"),
                          tuneLength = 5, trControl = control)
}

# Hyperparameters chosen for each method
print(sapply(fits, function(fit) {
  paste(names(fit$bestTune), signif(unlist(fit$bestTune), 3), sep = " = ",
        collapse = ", ")
}))

# Cross-validation accuracy of the best model of each method
comparison <- resamples(fits)
print(summary(comparison, metric = "Accuracy")$statistics$Accuracy)

# A single final evaluation of each model on the test set
print(sapply(fits, function(fit) {
  round(accuracy(test$Class, predict(fit, newdata = test)), 3)
}))
