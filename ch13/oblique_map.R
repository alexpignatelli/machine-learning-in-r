rm(list = ls())

source("countries.R")
labels <- rep(4, nrow(oblique))
labels[oblique$City == "ValleSottile"] <- 2
draw.country(oblique, oblique.border, "Oblique Rettaria", labels)

# The directions of the new coordinates X and Y
arrows(90, 90, 540, 540, col = "red3", lwd = 3, length = 0.15)
arrows(110, 70, 30, 150, col = "red3", lwd = 3, length = 0.15)
text(540, 540, "X", pos = 3, col = "red3", font = 2)
text(30, 150, "Y", pos = 3, col = "red3", font = 2)
print(round(sapply(oblique[, c("Northing", "Easting")], sd), 2))
