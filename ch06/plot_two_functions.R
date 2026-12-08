x <- seq(-4 * pi, 4 * pi, length.out = 400)
y <- 3 * sin(2 * x) + exp(-0.2 * x)
z <- 3 * cos(2 * x) + exp(-0.3 * x)

plot(x, y, main = "f(x) in black, g(x) in red",
     xlab = "x", ylab = "f(x), g(x)")
points(x, z, col = "red")   # add the second function to the same plot
