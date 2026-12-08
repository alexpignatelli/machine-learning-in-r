rm(list = ls())

a <- matrix(1:12, 4, 3, byrow = TRUE)
print(a)

# Reading components: [row, column]
print(a[2, 3])
print(a[1, 2:3])

# Whole rows and whole columns
print(a[1, ])     # first row
print(a[, 1])     # first column

# Changing values
a[1, 1] <- 72
a[1, 3] <- 123
a[2, 2:3] <- 1221
print(a)

# Dimensions: number of rows and number of columns
print(dim(a))
print(dim(a)[1])
print(dim(a)[2])
