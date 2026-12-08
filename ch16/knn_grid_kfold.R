rm(list = ls())

library(Rfast)
source("knn_functions.R")

df <- na.omit(read.csv("ml_example.csv", sep = ";"))
categorical <- c("D", "E", "G")

set.seed(123)
split <- split.train.test(df, test.fraction = 0.2)
train <- split$TrainingData
test <- split$TestData

# The grid of hyperparameters: every k with every distance
grid <- expand.grid(k = c(1, 3, 5, 7, 9, 11, 13, 15),
                    distance = c("euclidean", "manhattan"),
                    stringsAsFactors = FALSE)

n.folds <- 5
folds <- sample(rep(1:n.folds, length.out = nrow(train)))

grid$CVAccuracy <- 0
for (fold in 1:n.folds) {
  # preparation computed on the training folds only
  data <- prepare.train.test(train[folds != fold, ], train[folds == fold, ],
                             label = "Class", categorical = categorical)
  for (row in 1:nrow(grid)) {
    predicted <- Rfast::knn(xnew = data$x.test, y = factor(data$y.train),
                            x = data$x.train, k = grid$k[row],
                            dist.type = grid$distance[row])
    grid$CVAccuracy[row] <- grid$CVAccuracy[row] +
      accuracy(data$y.test, levels(factor(data$y.train))[predicted]) / n.folds
  }
}
grid$CVAccuracy <- round(grid$CVAccuracy, 3)
print(grid)

# Best pair of hyperparameters, then a single evaluation on the test set
best <- grid[which.max(grid$CVAccuracy), ]
data <- prepare.train.test(train, test, label = "Class",
                           categorical = categorical)
predicted <- Rfast::knn(xnew = data$x.test, y = factor(data$y.train),
                        x = data$x.train, k = best$k,
                        dist.type = best$distance)
predicted <- levels(factor(data$y.train))[predicted]
print(paste0("Best: k = ", best$k, ", ", best$distance,
             " - accuracy on the test set: ",
             round(accuracy(data$y.test, predicted), 3)))
