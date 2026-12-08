# Functions used in the examples of the chapter

# Assign each point (row of X) to the nearest centroid (row of centroids)
assign.to.centroids <- function(X, centroids) {
  distances <- matrix(0, nrow = nrow(X), ncol = nrow(centroids))
  for (j in 1:nrow(centroids)) {
    differences <- sweep(X, 2, centroids[j, ])
    distances[, j] <- sqrt(rowSums(differences^2))
  }
  return(apply(distances, 1, which.min))
}

# Centroid (mean point) of each group
compute.centroids <- function(X, groups, k) {
  centroids <- matrix(0, nrow = k, ncol = ncol(X))
  for (j in 1:k) {
    centroids[j, ] <- colMeans(X[groups == j, , drop = FALSE])
  }
  return(centroids)
}

# k-means written by hand: the initial centroids are k points chosen at
# random; assignment and update are repeated until nothing changes
my.kmeans <- function(X, k, max.iterations = 100) {
  X <- as.matrix(X)
  centroids <- X[sample(nrow(X), k), , drop = FALSE]
  history <- list()
  for (iteration in 1:max.iterations) {
    groups <- assign.to.centroids(X, centroids)
    history[[iteration]] <- list(centroids = centroids, groups = groups)
    new.centroids <- compute.centroids(X, groups, k)
    if (all(abs(new.centroids - centroids) < 1e-10)) {
      break
    }
    centroids <- new.centroids
  }
  tot.withinss <- sum((X - new.centroids[groups, ])^2)
  return(list(cluster = groups, centers = new.centroids,
              iterations = iteration, tot.withinss = tot.withinss,
              history = history))
}

# Calinski-Harabasz index of a result of kmeans() on n points
calinski.harabasz <- function(km, n) {
  k <- length(km$size)
  B <- km$betweenss
  W <- km$tot.withinss
  return((B / (k - 1)) / (W / (n - k)))
}
