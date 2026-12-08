rm(list = ls())

library(openxlsx)

# One vector per column
products <- c("pen", "notebook", "ruler")
prices <- c(1.20, 2.50, 0.90)
quantities <- c(10, 4, 6)

stock <- data.frame(Product = products, Price = prices,
                    Quantity = quantities)
print(stock)

# A new row: a one-row data frame with the same column names
new.row <- data.frame(Product = "eraser", Price = 0.60, Quantity = 12)
stock <- rbind(stock, new.row)

# A new column: a vector with one value per row
in.stock <- c(TRUE, FALSE, TRUE, TRUE)
stock <- cbind(stock, InStock = in.stock)
print(stock)

# Writing to files: row.names = FALSE does not write the row numbers
write.table(stock, "stock.csv", sep = ";", row.names = FALSE)
write.xlsx(stock, "stock.xlsx")
