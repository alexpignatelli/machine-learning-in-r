rm(list = ls())

library(kernlab)
source("svm_functions.R")

df <- na.omit(read.csv("ml_example.csv", sep = ";"))
categorical <- c("D", "E", "G")

set.seed(123)
split <- split.train.test(df, test.fraction = 0.2)
train <- split$TrainingData
test <- split$TestData

# Grid of hyperparameters on a logarithmic scale
grid <- expand.grid(C = c(0.1, 1, 10, 100, 1000),
                    sigma = c(0.001, 0.01, 0.1, 1, 10))

n.folds <- 5
folds <- sample(rep(1:n.folds, length.out = nrow(train)))

grid$CVAccuracy <- 0
for (fold in 1:n.folds) {
  data <- prepare.train.test(train[folds != fold, ], train[folds == fold, ],
                             label = "Class", categorical = categorical)
  for (row in 1:nrow(grid)) {
    model <- ksvm(data$x.train, factor(data$y.train), kernel = "rbfdot",
                  kpar = list(sigma = grid$sigma[row]), C = grid$C[row],
                  scaled = FALSE)
    predicted <- predict(model, data$x.test)
    grid$CVAccuracy[row] <- grid$CVAccuracy[row] +
      accuracy(data$y.test, predicted) / n.folds
  }
}
grid$CVAccuracy <- round(grid$CVAccuracy, 3)
# One row for each C, one column for each sigma
print(xtabs(CVAccuracy ~ C + sigma, data = grid))

# Best pair, then a single evaluation on the test set
best <- grid[which.max(grid$CVAccuracy), ]
data <- prepare.train.test(train, test, label = "Class",
                           categorical = categorical)
model <- ksvm(data$x.train, factor(data$y.train), kernel = "rbfdot",
              kpar = list(sigma = best$sigma), C = best$C, scaled = FALSE)
predicted <- predict(model, data$x.test)
print(table(Actual = data$y.test, Predicted = predicted))
print(paste0("Best: C = ", best$C, ", sigma = ", best$sigma,
             " - accuracy on the test set: ",
             round(accuracy(data$y.test, predicted), 3)))
