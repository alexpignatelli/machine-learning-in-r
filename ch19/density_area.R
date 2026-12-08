rm(list = ls())

# Heights (cm) described by a Gaussian with mean 173 and sd 10
mu <- 173
sigma <- 10

# Probability of a height between 170 and 180 cm: area under the curve
print(pnorm(180, mu, sigma) - pnorm(170, mu, sigma))
print(integrate(dnorm, 170, 180, mean = mu, sd = sigma)$value)
# The whole area is 1 (10 standard deviations on each side are enough)
print(integrate(dnorm, mu - 10 * sigma, mu + 10 * sigma, mean = mu,
                sd = sigma)$value)

x <- seq(140, 210, length.out = 400)
plot(x, dnorm(x, mu, sigma), type = "l", lwd = 2, col = "steelblue",
     xlab = "Height (cm)", ylab = "Probability density",
     main = "P(170 < height < 180)")
band <- seq(170, 180, length.out = 100)
polygon(c(170, band, 180), c(0, dnorm(band, mu, sigma), 0),
        col = "salmon", border = NA)
