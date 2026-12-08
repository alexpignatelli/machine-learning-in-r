rm(list = ls())

source("kmeans_functions.R")

# Three groups of points in the plane
set.seed(21)
X <- rbind(cbind(rnorm(20, 2, 0.7), rnorm(20, 6, 0.7)),
           cbind(rnorm(20, 6, 0.7), rnorm(20, 6, 0.7)),
           cbind(rnorm(20, 4, 0.7), rnorm(20, 2.5, 0.7)))

# Two different random initializations
for (s in c(15, 5)) {
  set.seed(s)
  result <- my.kmeans(X, k = 3)
  print(c(seed = s, iterations = result$iterations,
          WSS = round(result$tot.withinss, 2)))
}

# kmeans() of R with 25 initializations: the best one is kept
set.seed(123)
km <- kmeans(X, centers = 3, nstart = 25)
print(round(km$tot.withinss, 2))
