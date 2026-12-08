rm(list = ls())

v <- seq(1, 10, by = 0.5)
indices.to.change <- 11:13
index.to.show <- 13

old.message <- paste("The old value of component",
                     index.to.show,
                     "is",
                     v[index.to.show])
print(old.message)

v[indices.to.change] <- c(1111.1111, 2222.2222, 3333.3333)

new.message <- paste("The new value of component",
                     index.to.show,
                     "is",
                     v[index.to.show])
print(new.message)
