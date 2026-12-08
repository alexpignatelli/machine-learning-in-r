rm(list = ls())

# Two clusters X and Y and the four ways of measuring their distance
set.seed(11)
X <- cbind(rnorm(7, 0, 0.45), rnorm(7, 0, 0.7))
Y <- cbind(rnorm(7, 4, 0.45), rnorm(7, 0, 0.7))
D <- as.matrix(dist(rbind(X, Y)))[1:7, 8:14]
theta <- seq(0, 2 * pi, length.out = 200)

draw.clusters <- function(title) {
  plot(NA, xlim = c(-1.2, 5.2), ylim = c(-2, 2.2), asp = 1, axes = FALSE,
       xlab = "", ylab = "", main = title)
  for (cx in c(0, 4)) {
    lines(cx + 1.05 * cos(theta), 1.6 * sin(theta), col = "indianred",
          lwd = 1.5)
  }
}

par(mfrow = c(2, 2), mar = c(1, 1, 2.5, 1))

draw.clusters("Single linkage")
ij <- which(D == min(D), arr.ind = TRUE)
segments(X[ij[1], 1], X[ij[1], 2], Y[ij[2], 1], Y[ij[2], 2], lwd = 2,
         col = "blue")
points(X, pch = 16); points(Y, pch = 16)

draw.clusters("Complete linkage")
ij <- which(D == max(D), arr.ind = TRUE)
segments(X[ij[1], 1], X[ij[1], 2], Y[ij[2], 1], Y[ij[2], 2], lwd = 2,
         col = "blue")
points(X, pch = 16); points(Y, pch = 16)

draw.clusters("Average linkage")
for (i in 1:7) for (j in 1:7) {
  segments(X[i, 1], X[i, 2], Y[j, 1], Y[j, 2], col = "gray50", lwd = 0.6)
}
points(X, pch = 16); points(Y, pch = 16)

draw.clusters("Centroid linkage")
cX <- colMeans(X); cY <- colMeans(Y)
points(X, pch = 16); points(Y, pch = 16)
segments(cX[1], cX[2], cY[1], cY[2], lwd = 2, col = "blue")
points(rbind(cX, cY), pch = 4, cex = 2, lwd = 3, col = "red")

par(mfrow = c(1, 1), mar = c(5, 4, 4, 2) + 0.1)
