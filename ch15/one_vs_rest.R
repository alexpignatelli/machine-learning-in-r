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
confusion <- table(Actual = test$Class, Predicted = pred.test)

# One versus rest: each class in turn is the positive one
classes <- rownames(confusion)
results <- data.frame(Class = classes, Precision = 0, Recall = 0)
for (i in 1:length(classes)) {
  tp <- confusion[i, i]
  fp <- sum(confusion[, i]) - tp     # predicted i, actually another class
  fn <- sum(confusion[i, ]) - tp     # actually i, predicted another class
  results$Precision[i] <- round(tp / (tp + fp), 3)
  results$Recall[i] <- round(tp / (tp + fn), 3)
}
print(results)
