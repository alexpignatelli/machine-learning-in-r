f <- function(x1, x2, x3) 2 * x1^3 + x2^2 + 3 * x3
f(1, 1, 1)
f(2, 1, 2)
gradient.f <- function(x1, x2, x3) c(6 * x1^2, 2 * x2, 3)
gradient.f(1, 1, 1)
gradient.f(2, 1, 2)
