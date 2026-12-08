rm(list = ls())

# The perceptron of the cooking example, with the weights of the course
# slides (4, 2, 2) and bias -5
par(mar = c(0, 0, 0, 0))
plot(NA, xlim = c(-1.6, 7.4), ylim = c(-2.6, 2.3), asp = 1, axes = FALSE,
     xlab = "", ylab = "")
theta <- seq(0, 2 * pi, length.out = 60)
circle <- function(x, y, r, col) {
  polygon(x + r * cos(theta), y + r * sin(theta), col = col,
          border = "gray30")
}
labels <- c("Time", "Desire", "Ingredients")
in.y <- c(1.6, 0, -1.6)
cols <- c("firebrick3", "dodgerblue2", "forestgreen")
weights <- c(4, 2, 2)
centre <- c(3, 0)
for (i in 1:3) {
  segments(0, in.y[i], centre[1], centre[2], col = cols[i], lwd = 2)
  text(1.2, in.y[i] * 0.6 + 0.25, weights[i], font = 2, cex = 1.1)
  circle(0, in.y[i], 0.4, cols[i])
  text(-0.45, in.y[i], labels[i], pos = 2, cex = 0.95)
}
arrows(centre[1], -2.3, centre[1], -0.45, length = 0.1, lwd = 2,
       col = "goldenrod3")
text(centre[1] + 0.15, -2.3, "bias = -5", pos = 4, cex = 0.95)
circle(centre[1], centre[2], 0.45, "gray75")
# The step function drawn inside a small box next to the neuron
rect(3.5, 0.8, 4.7, 1.6, col = "white", border = "gray50")
segments(3.6, 0.9, 4.1, 0.9, col = "blue", lwd = 2)
segments(4.1, 1.5, 4.6, 1.5, col = "blue", lwd = 2)
segments(4.1, 0.9, 4.1, 1.5, col = "blue", lty = 2)
segments(centre[1], centre[2], 5.6, 0.9, col = "gray45", lwd = 2)
segments(centre[1], centre[2], 5.6, -0.9, col = "gray45", lwd = 2)
text(5.6, 0.9, "1 = Cook", pos = 4, cex = 0.95)
text(5.6, -0.9, "0 = Do not cook", pos = 4, cex = 0.95)
par(mar = c(5, 4, 4, 2) + 0.1)
