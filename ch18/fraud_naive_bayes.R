rm(list = ls())

library(openxlsx)
library(e1071)
source("bayes_functions.R")

fraud <- read.xlsx("FraudData.xlsx")
features <- c("AgeGroup", "Amount", "PayType", "Zone")

set.seed(123)
split <- split.train.test(fraud, test.fraction = 0.2)
train <- split$TrainingData
test <- split$TestData

# Categorical features need neither dummies nor standardization
Outcome <- factor(train$Outcome)
model <- naiveBayes(train[, features], Outcome)
print(model$apriori)
print(model$tables$AgeGroup)

predicted <- predict(model, test[, features])
print(table(Actual = test$Outcome, Predicted = predicted))
print(c(Training = accuracy(train$Outcome,
                            predict(model, train[, features])),
        Test = accuracy(test$Outcome, predicted)))

# Probabilities of the example transaction, model built on all the data
model.all <- naiveBayes(fraud[, features], factor(fraud$Outcome))
new <- data.frame(AgeGroup = "LessThan40", Amount = "Between500And1000",
                  PayType = "BankTransfer", Zone = "Asia")
print(round(predict(model.all, new, type = "raw"), 3))
