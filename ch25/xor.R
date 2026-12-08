rm(list = ls())

library(neuralnet)

# XOR: the output is 1 when exactly one of the two inputs is 1
xor.data <- data.frame(x1 = c(0, 0, 1, 1), x2 = c(0, 1, 0, 1),
                       y = c(0, 1, 1, 0))

# The perceptron learning rule never reaches zero errors
step <- function(z) ifelse(z > 0, 1, 0)
X <- as.matrix(xor.data[, 1:2])
w <- c(0, 0); b <- 0
for (epoch in 1:100) {
  errors <- 0
  for (i in 1:4) {
    error <- xor.data$y[i] - step(sum(w * X[i, ]) + b)
    w <- w + error * X[i, ]
    b <- b + error
    errors <- errors + abs(error)
  }
}
cat("Perceptron, errors in the last epoch:", errors, "\n")

# A network with a hidden layer of 3 neurons and sigmoid activations;
# training stops when all the derivatives of the error are below
# threshold (the default, 0.01, stops too early with only four records)
set.seed(123)
net <- neuralnet(y ~ x1 + x2, data = xor.data, hidden = 3,
                 act.fct = "logistic", linear.output = FALSE,
                 threshold = 1e-4, stepmax = 1e6)
output <- predict(net, xor.data)
print(cbind(xor.data, output = round(output[, 1], 3)))

# The trained network, with its weights
plot(net, rep = "best", information = FALSE, show.weights = TRUE)
