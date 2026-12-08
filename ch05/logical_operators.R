x <- 7
x > 5               # a comparison returns TRUE or FALSE
x == 10
x != 10
x > 5 & x < 10      # AND: both conditions must be true
x < 5 | x > 6       # OR: at least one condition must be true
!(x > 5)            # NOT: reverses the result

# On vectors, comparisons work component by component
v <- c(1, 2, 300, 4, 5)
w <- c(1, 2, 3, 400, 5)
v == w
(v > 2) & (w > 2)
