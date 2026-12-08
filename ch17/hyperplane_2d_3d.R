rm(list = ls())

set.seed(123)
par(mfrow = c(1, 2))

# Two features: the classes are separated by a straight line
green <- cbind(runif(20, 0, 3.5), runif(20, 0, 3))
red <- cbind(runif(20, 4, 7), runif(20, 4.5, 7))
plot(rbind(green, red), col = rep(c("green3", "red"), each = 20),
     pch = rep(c(16, 15), each = 20), xlim = c(0, 7), ylim = c(0, 7),
     xlab = "Feature 1", ylab = "Feature 2", main = "Two features: a line")
abline(a = 7.5, b = -1, lwd = 2, col = "steelblue")

# Three features: the classes are separated by a plane
blue <- cbind(runif(25, 0, 4), runif(25, 6, 10), runif(25, 5, 10))
red <- cbind(runif(25, 6, 10), runif(25, 0, 4), runif(25, 0, 5))
plane <- function(x1, x2) {
  return((x1 - x2) / 2 + 5)                 # height of the plane
}
grid <- seq(0, 10, length.out = 2)
view <- persp(grid, grid, outer(grid, grid, plane),
              zlim = c(0, 10), theta = 30, phi = 20, col = "palegreen",
              border = "darkgreen", xlab = "Feature 1", ylab = "Feature 2",
              zlab = "Feature 3", main = "Three features: a plane")
points(trans3d(blue[, 1], blue[, 2], blue[, 3], view), pch = 16,
       col = "blue")
points(trans3d(red[, 1], red[, 2], red[, 3], view), pch = 16, col = "red")
par(mfrow = c(1, 1))
