rm(list = ls())

f <- function(x1, x2) {
  return(sin(x1) * cos(x2 / 2) + 0.5 * cos(x1 + x2))
}
x1 <- seq(-4, 4, length.out = 60)
x2 <- seq(-4, 4, length.out = 60)
z <- outer(x1, x2, f)          # the value of f for each pair (x1, x2)

# Color of each facet according to its height
z.facet <- (z[-1, -1] + z[-1, -60] + z[-60, -1] + z[-60, -60]) / 4
palette <- hcl.colors(100, "viridis")
facet.colors <- palette[cut(z.facet, 100)]

persp(x1, x2, z, theta = 35, phi = 25, col = facet.colors, border = NA,
      xlab = "x1", ylab = "x2", zlab = "f(x1, x2)", ticktype = "detailed",
      main = "A function of two variables")
