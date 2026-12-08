rm(list = ls())

n.components <- 4000
values <- seq(1, 2000, length.out = n.components)

sum.1 <- 0
sum.2 <- 0

# Loop over the values
for (value in values) {
  sum.1 <- sum.1 + value
}

# Loop over the indices
for (index in 1:n.components) {
  sum.2 <- sum.2 + values[index]
}

print(paste("sum.1:", sum.1))
print(paste("sum.2:", sum.2))
print(paste("sum():", sum(values)))
