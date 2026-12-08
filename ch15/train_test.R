rm(list = ls())

source("evaluation_functions.R")

df <- na.omit(read.csv("ml_example.csv", sep = ";"))
features <- c("A", "B", "C", "F", "H")

set.seed(123)
split <- split.train.test(df, test.fraction = 0.2)
train <- split$TrainingData
test <- split$TestData
print(c(nrow(train), nrow(test)))

# Standardization with the means and standard deviations of the
# training data only, applied unchanged to the test data
train.means <- colMeans(train[, features])
train.sds <- apply(train[, features], 2, sd)
train.x <- scale(train[, features], center = train.means, scale = train.sds)
test.x <- scale(test[, features], center = train.means, scale = train.sds)

# The model with k = 1, evaluated on the training data and on the test data
pred.train <- knn.predict(train.x, train$Class, train.x, k = 1)
pred.test <- knn.predict(train.x, train$Class, test.x, k = 1)
print(paste("Accuracy on the training data:",
            round(accuracy(train$Class, pred.train), 3)))
print(paste("Accuracy on the test data:",
            round(accuracy(test$Class, pred.test), 3)))
