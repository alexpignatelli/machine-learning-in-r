rm(list = ls())

observed <- 176                               # an observed height (cm)

# Likelihood of the Gaussian with mean 173 and sd 10, given 176
print(round(dnorm(observed, mean = 173, sd = 10), 4))

# The data are fixed, the parameters change: different means
means <- c(160, 165, 170, 173, 176, 180, 185)
print(data.frame(Mean = means,
                 Likelihood = round(dnorm(observed, means, 10), 4)))

x <- seq(140, 210, length.out = 400)
plot(x, dnorm(x, 173, 10), type = "l", lwd = 2, col = "blue",
     xlab = "Height (cm)", ylab = "Probability density",
     main = "Likelihood for a height of 176 cm")
segments(observed, 0, observed, dnorm(observed, 173, 10), col = "red",
         lty = 2)
points(observed, dnorm(observed, 173, 10), pch = 16, col = "red")
text(observed, dnorm(observed, 173, 10), "L = 0.0381", pos = 4,
     col = "red")
