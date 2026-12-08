rm(list = ls())

library(rpart)
library(openxlsx)
source("tree_functions.R")

# Passenger data of Chapter 19, without the incomplete records
passengers <- read.xlsx("passengers.xlsx")
complete <- !is.na(passengers$Age) & passengers$Embarked != ""
passengers <- passengers[complete, ]
passengers$Survived <- ifelse(passengers$Survived == 1, "Yes", "No")
passengers <- to.factors(passengers)

set.seed(123)
split <- split.train.test(passengers, test.fraction = 0.2)
train <- split$TrainingData
test <- split$TestData

# A tree grown without limits: every node can be split again
big.tree <- rpart(Survived ~ ., data = train, method = "class",
                  control = rpart.control(cp = 0, minsplit = 2,
                                          minbucket = 1))
leaves <- function(tree) sum(tree$frame$var == "<leaf>")
evaluate <- function(tree) {
  return(round(c(Leaves = leaves(tree),
                 Training = accuracy(train$Survived,
                                     predict(tree, train, type = "class")),
                 Test = accuracy(test$Survived,
                                 predict(tree, test, type = "class"))), 3))
}
print(evaluate(big.tree))

# Complexity table: xerror is the error estimated by cross-validation
# on the training data (relative to the error of the root)
cp.table <- big.tree$cptable
print(round(head(cp.table, 12), 3))

# Pruning: keep the subtree with the smallest cross-validation error
best.cp <- cp.table[which.min(cp.table[, "xerror"]), "CP"]
pruned <- prune(big.tree, cp = best.cp)
print(evaluate(pruned))
