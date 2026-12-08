rm(list = ls())

library(kernlab)

par(mfrow = c(1, 2))

# Left: the boundary z = 10 of kernel_trick.R seen in the original space,
# where f(x) = (x^2 - 10) / 6 is positive outside and negative inside
x <- c(-5, -4, -2, -1, 1, 2, 4, 5)
red <- abs(x) > 3
curve((x^2 - 10) / 6, from = -6, to = 6, lwd = 2, col = "steelblue",
      xlab = "Feature x", ylab = "f(x)", main = "Boundary in 1D")
abline(h = 0)
abline(v = c(-sqrt(10), sqrt(10)), lty = 2, col = "green3", lwd = 2)
points(x, rep(0, 8), col = ifelse(red, "red", "blue"),
       pch = ifelse(red, 15, 16), cex = 1.6)

# Right: a Gaussian (RBF) kernel in two dimensions
set.seed(123)
n <- 150
features <- cbind(runif(n, -2.5, 2.5), runif(n, -2, 2))
inside <- (features[, 1]^2 / 2 + (features[, 2] + 0.3)^2) < 1.4
classes <- factor(ifelse(inside, "Class 2", "Class 1"))
model <- ksvm(features, classes, kernel = "rbfdot",
              kpar = list(sigma = 1), C = 10, scaled = FALSE)
print(paste("Training errors:", sum(predict(model, features) != classes)))
grid.x <- seq(-2.5, 2.5, length.out = 200)
grid.y <- seq(-2, 2, length.out = 200)
grid <- as.matrix(expand.grid(grid.x, grid.y))
decision <- matrix(predict(model, grid, type = "decision"), 200, 200)
plot(features, col = ifelse(inside, "deeppink", "royalblue"),
     pch = ifelse(inside, 18, 16), xlab = "Feature 1", ylab = "Feature 2",
     main = "Gaussian kernel in 2D")
contour(grid.x, grid.y, decision, levels = 0, drawlabels = FALSE,
        lwd = 2, add = TRUE)
par(mfrow = c(1, 1))
