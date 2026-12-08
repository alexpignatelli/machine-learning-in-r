rm(list = ls())

df <- read.csv("iris.csv", sep = ";")
measures <- df[, c("SepalLength", "SepalWidth", "PetalLength", "PetalWidth")]

# Variability of each feature
print(round(sapply(measures, sd), 3))

# Correlation between each pair of features
print(round(cor(measures), 2))
