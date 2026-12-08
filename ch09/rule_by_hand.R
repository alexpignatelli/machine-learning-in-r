rm(list = ls())

df <- read.csv("iris.csv", sep = ";")

# Procedural programming: the rule is written by the programmer
predicted <- ifelse(df$PetalLength < 2.5, "setosa", "other")
actual <- ifelse(df$Species == "setosa", "setosa", "other")
print(table(actual, predicted))
