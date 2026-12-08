# vat.rate has a default value: it can be omitted in the call
price.with.vat <- function(price, vat.rate = 22) {
  return(price * (1 + vat.rate / 100))
}

price.with.vat(100)                  # uses the default rate, 22%
price.with.vat(100, vat.rate = 10)   # overrides the default
