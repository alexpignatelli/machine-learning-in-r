rm(list = ls())

library(cluster)
source("kmeans_functions.R")

df <- read.csv("iris.csv", sep = ";")
dg <- df[, c("SepalLength", "SepalWidth", "PetalLength", "PetalWidth")]
distances <- dist(dg)

k.values <- 1:10
wss <- numeric(length(k.values))
ch <- rep(NA, length(k.values))
silhouette.width <- rep(NA, length(k.values))
for (k in k.values) {
  set.seed(123)
  km <- kmeans(dg, centers = k, nstart = 25)
  wss[k] <- km$tot.withinss
  if (k > 1) {
    # CH and silhouette are not defined for a single cluster
    ch[k] <- calinski.harabasz(km, nrow(dg))
    s <- silhouette(km$cluster, distances)
    silhouette.width[k] <- mean(s[, "sil_width"])
  }
}
print(data.frame(k = k.values, WSS = round(wss, 1), CH = round(ch, 1),
                 Silhouette = round(silhouette.width, 3)))

par(mfrow = c(1, 3))
plot(k.values, wss, type = "b", pch = 16, xlab = "Number of clusters k",
     ylab = "Total within-cluster sum of squares", main = "Elbow method")
plot(k.values, ch, type = "b", pch = 16, xlab = "Number of clusters k",
     ylab = "Calinski-Harabasz index", main = "Calinski-Harabasz")
plot(k.values, silhouette.width, type = "b", pch = 16,
     xlab = "Number of clusters k", ylab = "Average silhouette width",
     main = "Silhouette")
par(mfrow = c(1, 1))
