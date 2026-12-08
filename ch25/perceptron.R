rm(list = ls())

step <- function(z) ifelse(z > 0, 1, 0)

# All the combinations of the three binary features, and the decision:
# cook only if there is time and (desire to cook or ingredients)
cooking <- expand.grid(Ingredients = 0:1, Desire = 0:1, Time = 0:1)
cooking <- cooking[, c("Time", "Desire", "Ingredients")]
cooking$Cook <- with(cooking, Time * pmax(Desire, Ingredients))
X <- as.matrix(cooking[, 1:3])
y <- cooking$Cook

# Output of the perceptron for all the rows
perceptron.output <- function(X, w, b) step(X %*% w + b)[, 1]

# Arbitrary initial weights and bias
w <- c(1, -1, 1)
b <- 0.5
cooking$Initial <- perceptron.output(X, w, b)
print(cooking)

# Perceptron learning rule: after each row, weights and bias move by
# eta * (actual - predicted) * input
eta <- 1
for (epoch in 1:20) {
  errors <- 0
  for (i in 1:nrow(X)) {
    error <- y[i] - perceptron.output(X[i, , drop = FALSE], w, b)
    w <- w + eta * error * X[i, ]
    b <- b + eta * error
    errors <- errors + abs(error)
  }
  cat("Epoch", epoch, "- errors:", errors, "\n")
  if (errors == 0) break
}
print(c(w, b = b))
print(all(perceptron.output(X, w, b) == y))

# The weights of the course slides work too
print(all(perceptron.output(X, c(4, 2, 2), -5) == y))
