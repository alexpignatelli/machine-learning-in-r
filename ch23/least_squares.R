rm(list = ls())

source("regression_data.R")

# Residual sum of squares of a line y = a x + b
rss <- function(a, b) {
  return(sum((y - (a * x + b))^2))
}

# Least squares coefficients from the formulas
a <- sum((x - mean(x)) * (y - mean(y))) / sum((x - mean(x))^2)
b <- mean(y) - a * mean(x)
print(round(c(a = a, b = b), 4))

# The same with lm(): "(Intercept)" is b, "x" is a
fit <- lm(y ~ x)
print(fit$coefficients)

# No other line has a smaller RSS
print(round(c(LeastSquares = rss(a, b), Other1 = rss(3, 5),
              Other2 = rss(2.5, 4)), 1))
