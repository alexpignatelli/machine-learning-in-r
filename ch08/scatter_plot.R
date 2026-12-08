rm(list = ls())

df <- read.csv("iris.csv", sep = ";")

plot(df$SepalLength, df$PetalLength,
     xlab = "Sepal length (cm)", ylab = "Petal length (cm)",
     main = "Iris: sepal length and petal length")
