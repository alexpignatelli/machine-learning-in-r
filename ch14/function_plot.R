rm(list = ls())

source("example_function.R")

# Larger bottom and right margins: the labels go outside the plot
par(mar = c(6, 4, 4, 4.5))
x <- seq(-1, 1, by = 0.01)
plot(x, f(x), type = "l", lwd = 2, col = "dodgerblue3",
     xlab = "", ylab = "f(x)", main = "A function in the Cartesian plane")
mtext("x", side = 1, line = 4.3)

# Six points of the domain and their values
x.points <- c(-0.9, -0.5, -0.15, 0.2, 0.5, 0.86)
usr <- par("usr")    # limits of the plot region
for (i in 1:length(x.points)) {
  xi <- x.points[i]
  segments(xi, usr[3], xi, f(xi), col = "red", lty = 2)   # down to the x axis
  segments(xi, f(xi), usr[2], f(xi), col = "red", lty = 2) # right to the f axis
}
points(x.points, f(x.points), pch = 19)

# Labels x1...x6 under the x axis, f(x1)...f(x6) on the right axis
x.labels <- sapply(1:6, function(i) as.expression(bquote(x[.(i)])))
f.labels <- sapply(1:6, function(i) as.expression(bquote(f(x[.(i)]))))
axis(1, at = x.points, labels = x.labels, tick = FALSE, line = 1.4,
     col.axis = "red3")
axis(4, at = f(x.points), labels = f.labels, las = 1, cex.axis = 0.85,
     col.axis = "red3")
