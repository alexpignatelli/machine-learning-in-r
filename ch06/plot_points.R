x <- seq(-4 * pi, 4 * pi, length.out = 400)
y <- 3 * sin(2 * x) + exp(-0.2 * x)   # the function is applied to every component
plot(x, y)
