rm(list = ls())

source("kmeans_functions.R")

df <- read.csv("iris.csv", sep = ";")
# We pretend not to know the species: only the four measurements
dg <- df[, c("SepalLength", "SepalWidth", "PetalLength", "PetalWidth")]

# A very useful plot before clustering
pairs(dg, pch = 16, cex = 0.6)

set.seed(123)
km <- kmeans(dg, centers = 3, nstart = 25)
print(km$size)
print(round(km$centers, 2))

# Within-cluster sums of squares, their total, between and total
print(round(km$withinss, 2))
print(round(c(W = km$tot.withinss, B = km$betweenss, T = km$totss), 2))
print(round(calinski.harabasz(km, nrow(dg)), 1))

# The pair plot coloured by cluster
pairs(dg, col = c("red", "darkgreen", "blue")[km$cluster], pch = 16,
      cex = 0.6)

# Only now we look at the species
print(table(Species = df$Species, Cluster = km$cluster))
