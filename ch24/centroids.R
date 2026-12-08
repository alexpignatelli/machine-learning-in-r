rm(list = ls())

par(mfrow = c(1, 2))

# Left: four clusters and their centroids (black)
set.seed(7)
centres <- rbind(c(2.2, 1.6), c(1.4, 7.8), c(4.6, 6.0), c(7.6, 2.3))
sizes <- c(8, 7, 18, 17)
spreads <- c(0.3, 0.5, 0.75, 0.9)
cols <- c("royalblue", "magenta", "green3", "gold")
plot(NA, xlim = c(0, 10.5), ylim = c(0, 9.8), xlab = "feature 1",
     ylab = "feature 2", main = "Clusters and centroids")
for (i in 1:4) {
  p <- cbind(rnorm(sizes[i], centres[i, 1], spreads[i]),
             rnorm(sizes[i], centres[i, 2], spreads[i]))
  points(p, pch = 16, cex = 1.3, col = cols[i])
  points(colMeans(p)[1], colMeans(p)[2], pch = 16, cex = 1.8)
}

# Right: the centroid of a triangle is the intersection of its medians
A <- c(0, 0); B <- c(6, 0); C <- c(1.5, 5)
G <- (A + B + C) / 3
plot(rbind(A, B, C), pch = 21, bg = "white", asp = 1, axes = FALSE,
     xlab = "", ylab = "", xlim = c(-0.5, 6.5), ylim = c(-0.6, 5.6),
     main = "Centroid of a triangle")
polygon(rbind(A, B, C), lwd = 1.5)
for (V in list(list(A, (B + C) / 2), list(B, (A + C) / 2),
               list(C, (A + B) / 2))) {
  segments(V[[1]][1], V[[1]][2], V[[2]][1], V[[2]][2], col = "red",
           lwd = 1.3)
  points(V[[2]][1], V[[2]][2], pch = 21, bg = "white")
}
points(G[1], G[2], pch = 16, cex = 1.4)
text(A[1], A[2], "A", pos = 1); text(B[1], B[2], "B", pos = 1)
text(C[1], C[2], "C", pos = 3)
text(G[1] + 0.2, G[2] + 0.45, "G")      # in the gap between two medians

par(mfrow = c(1, 1))
