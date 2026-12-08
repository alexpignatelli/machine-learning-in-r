rm(list = ls())

source("evaluation_functions.R")

df <- na.omit(read.csv("ml_example.csv", sep = ";"))
features <- c("A", "B", "C", "F", "H")

set.seed(123)
split <- split.train.test(df, test.fraction = 0.2)
train <- split$TrainingData
test <- split$TestData

# Each training record is assigned at random to one of 5 folds
n.folds <- 5
folds <- sample(rep(1:n.folds, length.out = nrow(train)))
print(table(folds))

k.values <- c(1, 3, 5, 9, 15, 25, 51)
cv.accuracy <- numeric(length(k.values))
for (i in 1:length(k.values)) {
  fold.accuracy <- numeric(n.folds)
  for (fold in 1:n.folds) {
    fold.train <- train[folds != fold, ]
    fold.val <- train[folds == fold, ]
    # standardization parameters from the training folds only
    means <- colMeans(fold.train[, features])
    sds <- apply(fold.train[, features], 2, sd)
    x.train <- scale(fold.train[, features], center = means, scale = sds)
    x.val <- scale(fold.val[, features], center = means, scale = sds)
    pred <- knn.predict(x.train, fold.train$Class, x.val, k.values[i])
    fold.accuracy[fold] <- accuracy(fold.val$Class, pred)
  }
  cv.accuracy[i] <- mean(fold.accuracy)      # mean over the 5 folds
}
print(data.frame(k = k.values, CVAccuracy = round(cv.accuracy, 3)))

# Final model: best k, trained on the whole training set, tested once
best.k <- k.values[which.max(cv.accuracy)]
means <- colMeans(train[, features])
sds <- apply(train[, features], 2, sd)
x.train <- scale(train[, features], center = means, scale = sds)
x.test <- scale(test[, features], center = means, scale = sds)
pred.test <- knn.predict(x.train, train$Class, x.test, best.k)
print(paste("Best k:", best.k, "- accuracy on the test set:",
            round(accuracy(test$Class, pred.test), 3)))
