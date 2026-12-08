rm(list = ls())

library(class)
source("knn_functions.R")

df <- na.omit(read.csv("ml_example.csv", sep = ";"))

set.seed(123)
split <- split.train.test(df, test.fraction = 0.2)
data <- prepare.train.test(split$TrainingData, split$TestData,
                           label = "Class", categorical = c("D", "E", "G"))
print(round(data$x.train[1:3, ], 2))

# kNN has no training phase: the training records are used directly
# to classify the test records
predicted <- knn(train = data$x.train, test = data$x.test,
                 cl = data$y.train, k = 3)

print(table(Actual = data$y.test, Predicted = predicted))
print(paste("Accuracy:", round(accuracy(data$y.test, predicted), 3)))
