rm(list = ls())

source("kmeans_functions.R")

# The same points of the step-by-step example
set.seed(21)
X <- rbind(cbind(rnorm(20, 2, 0.7), rnorm(20, 6, 0.7)),
           cbind(rnorm(20, 6, 0.7), rnorm(20, 6, 0.7)),
           cbind(rnorm(20, 4, 0.7), rnorm(20, 2.5, 0.7)))

cols <- c("darkgreen", "darkorange", "blue")
par(mfrow = c(1, 2))
for (s in c(15, 5)) {
  set.seed(s)
  result <- my.kmeans(X, k = 3)
  plot(X, pch = 16, col = cols[result$cluster], xlab = "Variable 1",
       ylab = "Variable 2", xlim = c(-0.5, 8.5), ylim = c(0, 8.8),
       main = paste0("Initial seed ", s, ": WSS = ",
                     round(result$tot.withinss, 1)))
  points(result$centers, pch = 22, cex = 2.2, lwd = 2, bg = cols)
}
par(mfrow = c(1, 1))
