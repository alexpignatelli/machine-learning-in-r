rm(list = ls())

df <- read.csv("ml_example.csv", sep = ";")
classes <- factor(df$Class)
the.colors <- c("purple", "dodgerblue3", "forestgreen", "red3", "orange")

# Two features as coordinates, the label as the color of the point
plot(df$A, df$B, pch = 19, cex = 0.6, col = the.colors[classes],
     xlim = c(0, 12), xlab = "A", ylab = "B",
     main = "Records as points of the plane")
legend("right", legend = levels(classes), col = the.colors, pch = 19,
       bty = "n", cex = 0.8)
