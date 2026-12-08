x <- seq(-4 * pi, 4 * pi, length.out = 100)
y <- 3 * sin(2 * x) + exp(-0.2 * x)

plot(x, y, type = "n")        # draw the axes only, without the points
lines(x, y, col = "blue")     # add a line
points(x, y, col = "red")     # add the points
