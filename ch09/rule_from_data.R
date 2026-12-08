rm(list = ls())

df <- read.csv("iris.csv", sep = ";")
is.setosa <- df$Species == "setosa"

# Learning from the data: the threshold is computed from the examples,
# halfway between the longest setosa petal and the shortest other petal
longest.setosa <- max(df$PetalLength[is.setosa])
shortest.other <- min(df$PetalLength[!is.setosa])
threshold <- (longest.setosa + shortest.other) / 2
print(paste("Threshold learned from the data:", threshold))

predicted <- ifelse(df$PetalLength < threshold, "setosa", "other")
actual <- ifelse(is.setosa, "setosa", "other")
print(table(actual, predicted))
