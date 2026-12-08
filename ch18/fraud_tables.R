rm(list = ls())

library(openxlsx)

fraud <- read.xlsx("FraudData.xlsx")
print(head(fraud, 5))

# Prior probabilities of the classes
counts <- table(fraud$Outcome)
print(counts)
print(round(counts / sum(counts), 3))

# Distribution of each feature conditioned on the class:
# the columns are divided by the number of records of each class
for (feature in c("AgeGroup", "Amount", "PayType", "Zone")) {
  frequencies <- table(fraud[[feature]], fraud$Outcome)
  print(frequencies)
  print(round(prop.table(frequencies, margin = 2), 3))
}
