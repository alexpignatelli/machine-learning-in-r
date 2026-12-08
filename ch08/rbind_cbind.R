rm(list = ls())

# rbind(): the data frames must have the same columns
data.1 <- data.frame(x1 = c(7, 4, 4, 9), x2 = c(5, 2, 8, 9),
                     x3 = c(1, 2, 3, 4))
data.2 <- data.frame(x1 = c(9, 2), x2 = c(8, 5), x3 = c(7, 1))
full.data <- rbind(data.1, data.2)
print(full.data)

# cbind(): the data frames must have the same number of rows
activity <- data.frame(op.id = c("Op01", "Op02", "Op03", "Op04"),
                       units = c(23, 43, 21, 32))
operators <- data.frame(operator = c("Larry", "Curly", "Moe", "Jack"),
                        operator.age = c(30, 34, 29, 41))
activity.operators <- cbind(activity, operators)
print(activity.operators)
