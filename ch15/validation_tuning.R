rm(list = ls())

source("evaluation_functions.R")

df <- na.omit(read.csv("ml_example.csv", sep = ";"))
features <- c("A", "B", "C", "F", "H")

# Three sets: 60% training, 20% validation, 20% test
set.seed(123)
split <- split.train.test(df, test.fraction = 0.2)
test <- split$TestData
split.2 <- split.train.test(split$TrainingData, test.fraction = 0.25)
train <- split.2$TrainingData
validation <- split.2$TestData
print(c(nrow(train), nrow(validation), nrow(test)))

train.means <- colMeans(train[, features])
train.sds <- apply(train[, features], 2, sd)
standardize <- function(data) {
  return(scale(data[, features], center = train.means, scale = train.sds))
}
train.x <- standardize(train)

# Hyperparameter search: each k is evaluated on the validation set
k.values <- c(1, 3, 5, 9, 15, 25, 51)
val.accuracy <- numeric(length(k.values))
for (i in 1:length(k.values)) {
  pred <- knn.predict(train.x, train$Class, standardize(validation),
                      k.values[i])
  val.accuracy[i] <- accuracy(validation$Class, pred)
}
print(data.frame(k = k.values, ValidationAccuracy = round(val.accuracy, 3)))

# The best k is evaluated once on the test set
best.k <- k.values[which.max(val.accuracy)]
pred.test <- knn.predict(train.x, train$Class, standardize(test), best.k)
print(paste("Best k:", best.k, "- accuracy on the test set:",
            round(accuracy(test$Class, pred.test), 3)))
