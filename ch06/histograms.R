set.seed(123)
v <- rnorm(100, mean = 3, sd = 2)

hist(v)                                    # default bins
hist(v, breaks = 20)                       # about 20 bins
hist(v, breaks = seq(-10, 10, by = 2),     # bins with chosen limits
     col = "blue")
