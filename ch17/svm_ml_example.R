rm(list = ls())

library(kernlab)
source("svm_functions.R")        # the functions of knn_functions.R

df <- na.omit(read.csv("ml_example.csv", sep = ";"))

set.seed(123)
split <- split.train.test(df, test.fraction = 0.2)
data <- prepare.train.test(split$TrainingData, split$TestData,
                           label = "Class", categorical = c("D", "E", "G"))

# SVM with Gaussian (RBF) kernel; the data are already standardized
model <- ksvm(data$x.train, factor(data$y.train), kernel = "rbfdot",
              kpar = list(sigma = 0.1), C = 1, scaled = FALSE)
print(model)

predicted <- predict(model, data$x.test)
tab <- table(Actual = data$y.test, Predicted = predicted)
print(tab)
print(paste("Accuracy:", round(accuracy(data$y.test, predicted), 3)))

# Precision and recall of each class (one versus rest)
print(data.frame(Precision = round(diag(tab) / colSums(tab), 3),
                 Recall = round(diag(tab) / rowSums(tab), 3)))
