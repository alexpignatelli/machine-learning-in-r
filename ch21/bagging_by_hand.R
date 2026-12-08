rm(list = ls())

library(rpart)
source("forest_functions.R")

passengers <- read.passengers()
set.seed(123)
split <- split.train.test(passengers, test.fraction = 0.2)
train <- split$TrainingData
test <- split$TestData

# A single tree, with the default parameters of rpart
tree <- rpart(Survived ~ ., data = train, method = "class")
print(paste("Single tree:",
            round(accuracy(test$Survived,
                           predict(tree, test, type = "class")), 3)))

# Bagging: one tree for each bootstrap sample of the training data
n.trees <- 100
votes <- matrix("", nrow = nrow(test), ncol = n.trees)
for (b in 1:n.trees) {
  rows <- sample(nrow(train), replace = TRUE)
  tree.b <- rpart(Survived ~ ., data = train[rows, ], method = "class")
  votes[, b] <- as.character(predict(tree.b, test, type = "class"))
}
print(votes[1:3, 1:10])             # first 3 passengers, first 10 trees

# Majority vote of the trees for each test passenger
majority <- apply(votes, 1, function(v) names(which.max(table(v))))
print(paste("Bagging of", n.trees, "trees:",
            round(accuracy(test$Survived, majority), 3)))
