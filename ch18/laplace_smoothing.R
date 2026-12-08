rm(list = ls())

library(openxlsx)
library(e1071)

fraud <- read.xlsx("FraudData.xlsx")
features <- c("AgeGroup", "Amount", "PayType", "Zone")

# A very small training set: the first 20 transactions
small <- fraud[1:20, ]
# factors, so that naiveBayes() knows all the levels of each feature
for (feature in features) {
  small[[feature]] <- factor(small[[feature]],
                             levels = sort(unique(fraud[[feature]])))
}
print(table(small$Zone, small$Outcome))       # no fraud in Asia

Outcome <- factor(small$Outcome)
new <- data.frame(AgeGroup = "LessThan40", Amount = "MoreThan1000",
                  PayType = "PayPal", Zone = "Asia")
for (smoothing in c(0, 1)) {
  model <- naiveBayes(small[, features], Outcome, laplace = smoothing)
  print(paste("laplace =", smoothing))
  print(round(model$tables$Zone, 3))
  print(round(predict(model, new, type = "raw"), 3))
}
