rm(list = ls())

step <- function(z) ifelse(z > 0, 1, 0)
sigmoid <- function(z) 1 / (1 + exp(-z))

# A neuron with three inputs, its weights and its bias
x <- c(5, 2, -3)
w <- c(0.4, -1.5, 0.2)
b <- 1

# Weighted sum plus bias, then the activation function
z <- sum(w * x) + b
print(z)
print(c(step = step(z), sigmoid = round(sigmoid(z), 3)))
