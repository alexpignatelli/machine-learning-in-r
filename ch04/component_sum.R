rm(list = ls())

v <- seq(1, 3, by = 0.1)
w <- seq(3, 5, by = 0.1)

component.index <- 4

component.sum <- v[component.index] + w[component.index]

final.message <- paste("The sum of the components with index",
                       component.index,
                       "of v and w is",
                       component.sum)
print(final.message)
