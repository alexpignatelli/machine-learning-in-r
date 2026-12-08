rm(list = ls())

library(kernlab)

# The example of the course: the classes cannot be separated by a point
points <- data.frame(x = c(-5, -4, -2, -1, 1, 2, 4, 5),
                     Class = c("Red", "Red", "Blue", "Blue", "Blue", "Blue",
                               "Red", "Red"))
# The new feature z = x^2
points$z <- points$x^2
print(points)

# Linear SVM in the plane (x, z)
y <- factor(points$Class, levels = c("Blue", "Red"))
model <- ksvm(as.matrix(points[, c("x", "z")]), y, kernel = "vanilladot",
              C = 1000, scaled = FALSE)
w <- colSums(coef(model)[[1]] * xmatrix(model)[[1]])
b <- b(model)
print(round(c(w = w, b = b), 3))

colours <- ifelse(points$Class == "Red", "red", "blue")
symbols <- ifelse(points$Class == "Red", 15, 16)
par(mfrow = c(1, 2))
plot(points$x, rep(0, 8), col = colours, pch = symbols, cex = 1.6,
     xlim = c(-6, 6), ylim = c(-1, 1), xlab = "Feature x", ylab = "",
     main = "Original data (1D)")
abline(h = 0)
plot(points$x, points$z, col = colours, pch = symbols, cex = 1.6,
     xlim = c(-6, 6), ylim = c(0, 30), xlab = "Feature x",
     ylab = "New feature z = x^2", main = "Mapped data (2D)")
curve(x^2, from = -6, to = 6, add = TRUE, lty = 2)
abline(h = b / w[2], col = "green3", lwd = 2)          # z = 10
abline(h = (b + c(-1, 1)) / w[2], col = "green3", lty = 2)
par(mfrow = c(1, 1))
