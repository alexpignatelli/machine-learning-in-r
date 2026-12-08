rm(list = ls())

source("countries.R")
draw.country(straight, straight.border, "Straight Rettaria")
print(round(sapply(straight[, c("Northing", "Easting")], sd), 2))
