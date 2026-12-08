rm(list = ls())

library(nnet)
source("nn_functions.R")

df <- na.omit(read.csv("ml_example.csv", sep = ";"))

# The same split and the same preparation of Chapter 16: dummy variables
# and standardization computed on the training data only
set.seed(123)
split <- split.train.test(df, test.fraction = 0.2)
data <- prepare.train.test(split$TrainingData, split$TestData,
                           label = "Class", categorical = c("D", "E", "G"))
train <- data.frame(data$x.train, Class = factor(data$y.train))
test <- data.frame(data$x.test)

# One hidden layer with 6 neurons; the initial weights are random
set.seed(123)
model <- nnet(Class ~ ., data = train, size = 6, maxit = 500,
              trace = FALSE)
print(model)

predicted <- predict(model, newdata = test, type = "class")
print(table(Actual = data$y.test, Predicted = predicted))
print(paste("Accuracy:", round(accuracy(data$y.test, predicted), 3)))
