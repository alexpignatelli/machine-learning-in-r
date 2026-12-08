rm(list = ls())

# Input data
purchase.price.per.kg <- 0.52
quintals.purchased <- 34

price.per.kg.customer.1 <- 0.63
price.per.kg.customer.2 <- 0.71
price.per.kg.customer.3 <- 0.60
price.per.kg.customer.4 <- 0.69

quintals.customer.1 <- 10
quintals.customer.2 <- 4
quintals.customer.3 <- 14
quintals.customer.4 <- 6

# Conversion factor: 1 quintal = 100 kg
kg.per.quintal <- 100

# From quintals to kilograms
kg.purchased <- quintals.purchased * kg.per.quintal
kg.customer.1 <- quintals.customer.1 * kg.per.quintal
kg.customer.2 <- quintals.customer.2 * kg.per.quintal
kg.customer.3 <- quintals.customer.3 * kg.per.quintal
kg.customer.4 <- quintals.customer.4 * kg.per.quintal

# Cost of the purchase
total.cost <- purchase.price.per.kg * kg.purchased

# Revenue from each customer and total revenue
revenue.customer.1 <- price.per.kg.customer.1 * kg.customer.1
revenue.customer.2 <- price.per.kg.customer.2 * kg.customer.2
revenue.customer.3 <- price.per.kg.customer.3 * kg.customer.3
revenue.customer.4 <- price.per.kg.customer.4 * kg.customer.4

total.revenue <- revenue.customer.1 +
                 revenue.customer.2 +
                 revenue.customer.3 +
                 revenue.customer.4

# Profit
profit <- total.revenue - total.cost
print(paste("The total profit was", profit, "euros"))
