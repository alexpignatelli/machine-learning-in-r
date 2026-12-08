rm(list = ls())

library(kernlab)

set.seed(123)
pink <- cbind(runif(12, 0.5, 4), runif(12, 4.5, 9))
blue <- cbind(runif(12, 5, 9.5), runif(12, 0.5, 5.5))
x <- rbind(pink, blue)
y <- factor(rep(c("Pink", "Blue"), each = 12), levels = c("Pink", "Blue"))

# Linear SVM with hard margin
model <- ksvm(x, y, kernel = "vanilladot", C = 1000, scaled = FALSE)
w <- colSums(coef(model)[[1]] * xmatrix(model)[[1]])
b <- b(model)
print(round(c(w = w, b = b), 3))
print(round(x[SVindex(model), ], 2))                 # support vectors

# Boundary w1 x1 + w2 x2 - b = 0, and margins at -1 and +1
plot(x, col = ifelse(y == "Pink", "hotpink", "blue"), pch = 16,
     xlim = c(0, 10), ylim = c(0, 10), xlab = "Feature 1",
     ylab = "Feature 2", main = "Maximum margin")
for (level in c(-1, 0, 1)) {
  abline(a = (b + level) / w[2], b = -w[1] / w[2],
         lty = ifelse(level == 0, 1, 2), lwd = 2, col = "darkgreen")
}
points(x[SVindex(model), ], cex = 2.2, lwd = 2)       # circled
abline(a = 1.5, b = 0.75, col = "gray50", lty = 3, lwd = 2)  # another one
legend("topright", legend = c("Maximum margin boundary", "Margins",
                              "Another separating line"),
       col = c("darkgreen", "darkgreen", "gray50"), lty = c(1, 2, 3),
       lwd = 2, bg = "white")
