f <- function(x) x^2
h <- c(1, 0.1, 0.01, 0.001, 0.0001)
(f(3 + h) - f(3)) / h        # tends to the derivative 2 * 3 = 6
