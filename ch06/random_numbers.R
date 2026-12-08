set.seed(123)   # makes the random numbers reproducible

runif(5, min = 1.5, max = 5.5)       # uniform distribution between 1.5 and 5.5
sample(1:40, 10)                     # 10 different integers from 1 to 40
sample(1:6, 10, replace = TRUE)      # 10 rolls of a die: repetitions allowed
rnorm(5, mean = 3, sd = 2)           # normal (Gaussian) distribution
