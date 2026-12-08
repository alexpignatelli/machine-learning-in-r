rm(list = ls())

# Three groups of points with different spreads, without labels
set.seed(123)
blue <- cbind(rnorm(300, 0.8, 0.9), rnorm(300, 1.6, 1.1))
red <- cbind(rnorm(300, 3, 0.45), rnorm(300, 0.2, 0.45))
green <- cbind(rnorm(300, 3, 0.8), rnorm(300, 3.4, 1.0))
points.2d <- rbind(blue, red, green)
colnames(points.2d) <- c("x1", "x2")

km <- kmeans(points.2d, centers = 3, nstart = 25)

par(mfrow = c(1, 2))
plot(points.2d, pch = 16, cex = 0.5, col = "blue",
     main = "Original unclustered data")
plot(points.2d, pch = 16, cex = 0.5,
     col = c("blue", "red", "darkgreen")[km$cluster],
     main = "Clustered data")
points(km$centers, pch = 4, cex = 2, lwd = 3)
par(mfrow = c(1, 1))
