rm(list = ls())

source("evaluation_functions.R")

df <- na.omit(read.csv("ml_example.csv", sep = ";"))
features <- c("A", "B", "C", "F", "H")
set.seed(123)
split <- split.train.test(df, test.fraction = 0.2)
train <- split$TrainingData
test <- split$TestData
train.means <- colMeans(train[, features])
train.sds <- apply(train[, features], 2, sd)
train.x <- scale(train[, features], center = train.means, scale = train.sds)
test.x <- scale(test[, features], center = train.means, scale = train.sds)

pred.test <- knn.predict(train.x, train$Class, test.x, k = 15)

# Rows: actual classes; columns: predicted classes
confusion <- table(Actual = test$Class, Predicted = pred.test)
print(confusion)
print(paste("Accuracy:", round(sum(diag(confusion)) / sum(confusion), 3)))
