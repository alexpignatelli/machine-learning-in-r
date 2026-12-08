rm(list = ls())

source("kmeans_functions.R")

# Three groups of points in the plane
set.seed(21)
X <- rbind(cbind(rnorm(20, 2, 0.7), rnorm(20, 6, 0.7)),
           cbind(rnorm(20, 6, 0.7), rnorm(20, 6, 0.7)),
           cbind(rnorm(20, 4, 0.7), rnorm(20, 2.5, 0.7)))

# Initial centroids that need several iterations
set.seed(15)
result <- my.kmeans(X, k = 3)
print(result$iterations)

cols <- c("darkgreen", "darkorange", "blue")
light <- c("#CDE6CD", "#FBE3C4", "#CCD9F2")
grid <- as.matrix(expand.grid(x = seq(-0.5, 8.5, length.out = 220),
                              y = seq(0, 8.8, length.out = 220)))

draw.step <- function(centroids, groups, title, show.groups = TRUE) {
  regions <- assign.to.centroids(grid, centroids)
  plot(NA, xlim = c(-0.5, 8.5), ylim = c(0, 8.8), xlab = "Variable 1",
       ylab = "Variable 2", main = title, xaxs = "i", yaxs = "i")
  points(grid, pch = 15, cex = 0.35, col = light[regions])
  point.cols <- if (show.groups) cols[groups] else "gray40"
  points(X, pch = 16, col = point.cols)
  points(centroids, pch = 22, cex = 2.2, lwd = 2, bg = cols)
}

h <- result$history
n <- length(h)
par(mfrow = c(2, 2), mar = c(4, 4, 2.5, 1))
draw.step(h[[1]]$centroids, h[[1]]$groups,
          "1. Initial centroids: assignment")
draw.step(h[[2]]$centroids, h[[1]]$groups,
          "2. Centroids recomputed", show.groups = TRUE)
draw.step(h[[2]]$centroids, h[[2]]$groups, "3. New assignment")
draw.step(h[[n]]$centroids, h[[n]]$groups,
          paste0("4. Convergence (iteration ", n, ")"))
par(mfrow = c(1, 1), mar = c(5, 4, 4, 2) + 0.1)
