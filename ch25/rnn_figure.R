rm(list = ls())

# A recurrent network unrolled in time: at each step the same network
# receives the consumption of one day and the state, and returns the
# prediction for the next day and the new state
consumption <- c(12.5, 13.0, 12.8, 13.2)
par(mar = c(0, 0, 0, 0))
plot(NA, xlim = c(-1.6, 9.4), ylim = c(-2.5, 2.6), asp = 1, axes = FALSE,
     xlab = "", ylab = "")
theta <- seq(0, 2 * pi, length.out = 60)
box <- function(x, y, label, col) {
  rect(x - 0.45, y - 0.3, x + 0.45, y + 0.3, col = col, border = "gray30")
  text(x, y, label, cex = 0.8)
}
xs <- c(1, 3.2, 5.4, 8.4)
# Initial state
polygon(-0.6 + 0.42 * cos(theta), 0.42 * sin(theta), col = "lightsteelblue",
        border = "gray30")
text(-0.6, 0, "State\n0", cex = 0.7)
arrows(-0.18, 0, xs[1] - 0.42, 0, length = 0.08)
for (t in 1:4) {
  label.t <- if (t < 4) t else "N"
  polygon(xs[t] + 0.42 * cos(theta), 0.42 * sin(theta), col = "cornflowerblue",
          border = "gray30")
  text(xs[t], 0, "RNN", cex = 0.75, col = "white", font = 2)
  box(xs[t], -1.5, bquote(x[.(label.t)]), "salmon")
  box(xs[t], 1.5, bquote(y[.(label.t)]), "orange")
  arrows(xs[t], -1.2, xs[t], -0.42, length = 0.08)
  arrows(xs[t], 0.42, xs[t], 1.2, length = 0.08)
  text(xs[t], -2.25, paste("Time step", label.t), cex = 0.7)
  if (t < 3) {
    arrows(xs[t] + 0.42, 0, xs[t + 1] - 0.42, 0, length = 0.08)
    text((xs[t] + xs[t + 1]) / 2, 0.22, "state", cex = 0.65)
  }
  if (t < 4) {
    text(xs[t] + 0.55, -1.5, sprintf("%.1f", consumption[t]), pos = 4, cex = 0.75,
         col = "firebrick")
    text(xs[t] + 0.55, 1.5, sprintf("%.1f", consumption[t + 1]), pos = 4, cex = 0.75,
         col = "darkorange3")
  }
}
arrows(xs[3] + 0.42, 0, 6.5, 0, length = 0.08)
text(6.9, 0, "...", cex = 1.5)
arrows(7.3, 0, xs[4] - 0.42, 0, length = 0.08)
par(mar = c(5, 4, 4, 2) + 0.1)
