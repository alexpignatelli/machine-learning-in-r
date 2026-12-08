# The sales model: features (price, promo) and parameters
# (scale factor, elasticity, promotion factor)
sales.model <- function(price, promo, scale.factor, elasticity,
                        promo.factor) {
  return(scale.factor * price^elasticity * promo.factor^promo)
}

# Mean absolute error: the average distance between the computed
# values and the actual ones
mean.abs.error <- function(computed, actual) {
  return(mean(abs(computed - actual)))
}
