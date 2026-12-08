rm(list = ls())

df <- read.csv("iris.csv", sep = ";")
dg <- df[, c("SepalLength", "SepalWidth", "PetalLength", "PetalWidth")]

# Distances between all the pairs of flowers: 150 * 149 / 2 = 11175
d <- dist(dg, method = "euclidean")
print(length(d))

# Complete linkage; other choices: "single", "average", "centroid",
# "ward.D2"
fit <- hclust(d, method = "complete")
print(round(tail(fit$height, 5), 2))

plot(fit, labels = FALSE, hang = -1, main = "Complete linkage",
     xlab = "", sub = "", ylab = "Distance")
n.groups <- 3
rect.hclust(fit, k = n.groups, border = "red")
groups <- cutree(fit, k = n.groups)

print(table(Species = df$Species, Cluster = groups))
