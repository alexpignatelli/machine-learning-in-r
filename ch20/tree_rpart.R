rm(list = ls())

library(rpart)
library(partykit)                    # only for the plot of the tree
source("tree_functions.R")

df <- to.factors(na.omit(read.csv("ml_example.csv", sep = ";")))

set.seed(123)
split <- split.train.test(df, test.fraction = 0.2)
train <- split$TrainingData
test <- split$TestData

# Classification tree with the Gini index (the default of rpart)
tree <- rpart(Class ~ ., data = train, method = "class",
              parms = list(split = "gini"))
print(tree)
# Each leaf shows the class, the number of training records and the
# percentage of errors, on three lines so that the leaves do not overlap
leaf.text <- function(info) {
  c(as.character(info$prediction), paste("n =", info$n),
    paste0("err = ", round(info$error, 1), "%"))
}
plot(as.party(tree), type = "simple", gp = gpar(fontsize = 10),
     tp_args = list(FUN = leaf.text))

predicted <- predict(tree, test, type = "class")
print(table(Actual = test$Class, Predicted = predicted))
print(paste("Accuracy (Gini):", round(accuracy(test$Class, predicted), 3)))

# The same with the entropy ("information" in rpart)
tree.entropy <- rpart(Class ~ ., data = train, method = "class",
                      parms = list(split = "information"))
predicted <- predict(tree.entropy, test, type = "class")
print(paste("Accuracy (entropy):",
            round(accuracy(test$Class, predicted), 3)))
