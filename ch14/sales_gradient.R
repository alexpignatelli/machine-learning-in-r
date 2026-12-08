# Mean squared error of the sales model and its three partial derivatives
sales.mse <- function(parameters, price, promo, sales) {
  calc.sales <- parameters[1] * price^parameters[2] * parameters[3]^promo
  return(mean((calc.sales - sales)^2))
}

sales.gradient <- function(parameters, price, promo, sales) {
  sf <- parameters[1]
  beta <- parameters[2]
  pf <- parameters[3]
  m <- length(sales)
  r <- sf * price^beta * pf^promo - sales               # the residuals r_j
  d.sf <- 2 / m * sum(r * price^beta * pf^promo)
  d.beta <- 2 / m * sum(r * sf * price^beta * log(price) * pf^promo)
  d.pf <- 2 / m * sum(r * sf * price^beta * promo * pf^(promo - 1))
  return(c(d.sf, d.beta, d.pf))
}
