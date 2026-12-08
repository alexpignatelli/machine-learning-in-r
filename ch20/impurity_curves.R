rm(list = ls())

# Entropy and Gini index of a node with two classes, as a function of
# the proportion p of the first class
p <- seq(0.001, 0.999, length.out = 500)
entropy <- -(p * log2(p) + (1 - p) * log2(1 - p))
gini <- 1 - (p^2 + (1 - p)^2)

plot(p, entropy, type = "l", lwd = 2, col = "darkorange", ylim = c(0, 1),
     xlab = "Proportion of class A in the node", ylab = "Impurity",
     main = "Impurity of a node with two classes")
lines(p, gini, lwd = 2, col = "steelblue")
points(c(0.5, 0.9, 0.5, 0.9), c(1, 0.469, 0.5, 0.18), pch = 16)
legend("bottom", legend = c("Entropy", "Gini index"),
       col = c("darkorange", "steelblue"), lwd = 2, bg = "white")
