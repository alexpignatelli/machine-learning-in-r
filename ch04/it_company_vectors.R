rm(list = ls())

# One vector per column of the table, one component per product:
# laptops, desktops, printers, tablets, mice, keyboards
purchase.prices <- c(856.23, 359.12, 167.98, 401.22, 4.56, 4.22)
units.purchased <- c(20, 25, 40, 50, 100, 100)
selling.prices  <- c(1356.23, 689.21, 342.22, 782.45, 9.45, 9.99)
units.sold      <- c(16, 18, 33, 36, 74, 78)
vat.factor <- 1.20

# Component-by-component products, then the sum
total.cost    <- sum(purchase.prices * units.purchased)
total.revenue <- sum(selling.prices * units.sold)

net.revenue <- total.revenue / vat.factor
profit <- net.revenue - total.cost
print(paste("The final profit is", round(profit, 2), "euros"))
