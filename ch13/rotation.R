rm(list = ls())

source("countries.R")

# New coordinates: the axes rotated by 45 degrees
oblique$X <- (oblique$Easting + oblique$Northing) / sqrt(2)
oblique$Y <- (oblique$Northing - oblique$Easting) / sqrt(2)
print(cbind(oblique[, 1:3], round(oblique[, c("X", "Y")], 2)))

print(round(c(sd(oblique$X), sd(oblique$Y)), 2))
print(round(100 * sd(oblique$Y)^2 / (sd(oblique$X)^2 + sd(oblique$Y)^2), 2))
