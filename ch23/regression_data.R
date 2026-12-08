# Simulated data of the examples (as in the course slides):
# y = 3 x + 5 plus a Gaussian noise with standard deviation 2
set.seed(123)
x <- seq(-10, 10, length.out = 100)
y <- 3 * x + 5 + rnorm(length(x), mean = 0, sd = 2)
