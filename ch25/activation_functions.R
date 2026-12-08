rm(list = ls())

step <- function(z) ifelse(z > 0, 1, 0)
sigmoid <- function(z) 1 / (1 + exp(-z))
relu <- function(z) pmax(0, z)

z <- seq(-5, 5, length.out = 401)
par(mfrow = c(2, 2), mar = c(4, 4, 2.5, 1))
plot(z, step(z), type = "n", ylim = c(-0.1, 1.1), xlab = "z",
     ylab = expression(varphi(z)), main = "Step")
segments(-5, 0, 0, 0, lwd = 2, col = "blue")
segments(0, 1, 5, 1, lwd = 2, col = "blue")
segments(0, 0, 0, 1, lty = 2, col = "gray50")
plot(z, sigmoid(z), type = "l", lwd = 2, col = "blue", xlab = "z",
     ylab = expression(varphi(z)), main = "Sigmoid")
abline(h = c(0, 1), lty = 3, col = "gray50")
plot(z, tanh(z), type = "l", lwd = 2, col = "blue", xlab = "z",
     ylab = expression(varphi(z)), main = "Hyperbolic tangent")
abline(h = c(-1, 1), lty = 3, col = "gray50")
plot(z, relu(z), type = "l", lwd = 2, col = "blue", xlab = "z",
     ylab = expression(varphi(z)), main = "ReLU")
par(mfrow = c(1, 1), mar = c(5, 4, 4, 2) + 0.1)
