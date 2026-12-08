x <- c(10, 11, 11, 12, 12, 13, 80)
max(x) - min(x)                        # range
N <- length(x)
sum((x - mean(x))^2) / N               # variance with N
var(x)                                 # R divides by N - 1
sqrt(sum((x - mean(x))^2) / N)         # standard deviation with N
sd(x)                                  # R divides by N - 1
IQR(x)                                 # interquartile range Q3 - Q1
