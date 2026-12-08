rm(list = ls())

# One neuron (grey) with three neurons in the previous layer and three in
# the next one, as in the course slides
par(mar = c(0, 0, 0, 0))
plot(NA, xlim = c(-0.6, 7.6), ylim = c(-2.6, 2.4), asp = 1, axes = FALSE,
     xlab = "", ylab = "")
theta <- seq(0, 2 * pi, length.out = 60)
circle <- function(x, y, r, col) {
  polygon(x + r * cos(theta), y + r * sin(theta), col = col,
          border = "gray30")
}
inputs <- c(5, 2, -3)
in.y <- c(1.6, 0, -1.6)
in.cols <- c("firebrick3", "dodgerblue2", "forestgreen")
out.y <- c(1.6, 0, -1.6)
out.cols <- c("gold", "mediumpurple3", "white")
centre <- c(3.2, 0)
for (i in 1:3) {
  segments(0, in.y[i], centre[1], centre[2], col = in.cols[i], lwd = 2)
  text(1.1, in.y[i] + (centre[2] - in.y[i]) * 0.34 + 0.22,
       bquote(w[.(i)]), cex = 1.1)
  segments(centre[1], centre[2], 6.4, out.y[i], col = "gray45", lwd = 2)
  text(5.15, out.y[i] * 0.61 + 0.4, bquote(w[.(i + 3)] * f(z)), cex = 1)
}
arrows(centre[1], -2.3, centre[1], -0.42, length = 0.1, lwd = 2)
text(centre[1] + 0.2, -2.3, "b", cex = 1.2, pos = 4)
for (i in 1:3) {
  circle(0, in.y[i], 0.38, in.cols[i])
  text(0, in.y[i], inputs[i], col = "white", font = 2, cex = 1.2)
  circle(6.4, out.y[i], 0.38, out.cols[i])
}
circle(centre[1], centre[2], 0.42, "gray75")
text(centre[1], centre[2], "z | f", cex = 0.9)
par(mar = c(5, 4, 4, 2) + 0.1)
