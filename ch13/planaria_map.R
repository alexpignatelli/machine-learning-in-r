rm(list = ls())

source("countries.R")
labels <- rep(4, nrow(planaria))
labels[planaria$City == "Lunapiana"] <- 3
draw.country(planaria, planaria.border, "Planaria", labels)
