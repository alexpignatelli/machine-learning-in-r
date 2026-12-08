rm(list = ls())

library(openxlsx)

fraud <- read.xlsx("FraudData.xlsx")
new <- c(AgeGroup = "LessThan40", Amount = "Between500And1000",
         PayType = "BankTransfer", Zone = "Asia")

# Score of a class: prior times the product of the conditional
# probabilities of the values of the new transaction
score <- function(class) {
  records <- fraud[fraud$Outcome == class, ]
  value <- nrow(records) / nrow(fraud)                     # prior
  for (feature in names(new)) {
    value <- value * mean(records[[feature]] == new[feature])
  }
  return(value)
}
scores <- c(OK = score("OK"), Fraud = score("Fraud"))
print(round(scores, 4))
print(round(scores / sum(scores), 3))        # normalized: probabilities
