rm(list = ls())

source("sales_gradient.R")
df <- read.csv("sales.csv", sep = ";")

# Initial parameters (the first attempt of Chapter 10) and one learning
# rate for each parameter, because their scales are very different
parameters <- c(300, -0.5, 5.3)
learning.rate <- c(0.1, 2e-6, 2e-6)
n.steps <- 10000

errors <- numeric(n.steps)
for (step in 1:n.steps) {
  gradient <- sales.gradient(parameters, df$Price, df$Promo, df$Sales)
  parameters <- parameters - learning.rate * gradient
  errors[step] <- sales.mse(parameters, df$Price, df$Promo, df$Sales)
  if (step %in% c(1, 10, 100, 1000, 5000, 10000)) {
    print(paste("Step", step, "- parameters:",
                paste(round(parameters, 4), collapse = ", "),
                "- MSE:", round(errors[step], 3)))
  }
}

plot(1:n.steps, errors, type = "l", log = "y", lwd = 2,
     xlab = "Step", ylab = "MSE (logarithmic scale)",
     main = "Gradient descent on the sales model")
