rm(list = ls())

library(neuralnet)
source("draw_network.R")

xor.data <- data.frame(x1 = c(0, 0, 1, 1), x2 = c(0, 1, 0, 1),
                       y = c(0, 1, 1, 0))
set.seed(123)
net <- neuralnet(y ~ x1 + x2, data = xor.data, hidden = 3,
                 act.fct = "logistic", linear.output = FALSE,
                 threshold = 1e-4, stepmax = 1e6)

layout(matrix(1:2, 1), widths = c(1, 1.4))
# Left: the four records; no straight line separates the two classes
par(mar = c(4.5, 4.5, 2.5, 1))
plot(xor.data$x1, xor.data$x2, pch = 21, cex = 3,
     bg = c("white", "black")[xor.data$y + 1], xlim = c(-0.4, 1.4),
     ylim = c(-0.4, 1.4), xlab = "x1", ylab = "x2", main = "XOR",
     asp = 1)
legend("top", legend = c("y = 0", "y = 1"), pch = 21,
       pt.bg = c("white", "black"), pt.cex = 1.5, horiz = TRUE, bty = "n")

# Right: the trained network; the weights are rounded, the biases
# (first row of each matrix) are written next to the neurons: above the
# top hidden neuron, below the others, where no edge passes
par(mar = c(0, 0, 2.5, 0))
w <- net$weights[[1]]
weights <- list(t(round(w[[1]][-1, ], 1)), t(round(w[[2]][-1, , drop = FALSE], 1)))
pos <- draw.network(c(2, 3, 1), weights = weights, in.labels = c("x1", "x2"),
                    out.labels = "y", label.pos = c(0.25, 0.5), radius = 0.17,
                    x.gap = 2.4, y.gap = 1.6, cex.w = 0.95)
title("Trained network")
off <- c(0.36, -0.36, -0.36)
text(pos$x[2], pos$y[[2]] + off, paste("b =", round(w[[1]][1, ], 1)),
     cex = 0.9, col = "gray25")
text(pos$x[3], pos$y[[3]] - 0.36, paste("b =", round(w[[2]][1, 1], 1)),
     cex = 0.9, col = "gray25")
layout(1)
par(mar = c(5, 4, 4, 2) + 0.1)
