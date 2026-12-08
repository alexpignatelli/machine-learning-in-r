heights.9 <- c(1.63, 1.65, 1.66, 1.67, 1.68, 1.69, 1.69, 1.69, 1.69)
heights.10 <- c(1.60, 1.63, 1.65, 1.66, 1.67, 1.68, 1.69, 1.69, 1.69, 1.69)
median(heights.9)          # odd number of values: the central one
median(heights.10)         # even number: mean of the two central ones
values <- c(24, 25, 26, 27, 30, 32, 40, 44, 50, 52, 55, 57)
quantile(values)           # minimum, quartiles and maximum
quantile(values, 0.8)      # the 80th percentile
fivenum(values)            # Tukey's method: other quartiles
