source("countries.R")
pca <- prcomp(oblique[, c("Northing", "Easting")])
pca
summary(pca)
