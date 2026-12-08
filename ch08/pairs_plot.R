rm(list = ls())

df <- read.csv("iris.csv", sep = ";")

# One color per species: the levels of the factor fix the order
species <- factor(df$Species)
the.colors <- c("forestgreen", "dodgerblue3", "saddlebrown")
point.colors <- the.colors[species]   # each value gets the color of its code

# Save the graphical parameters, to restore them at the end
old.par <- par(no.readonly = TRUE)

# oma: outer margins (bottom, left, top, right); more space on the
# right for the legend
pairs(df[, 2:5], bg = point.colors, pch = 21, oma = c(3, 3, 3, 12))

par(xpd = TRUE)    # allows drawing outside the plotting region
legend("right", legend = levels(species), fill = the.colors,
       title = "Species", bty = "n", cex = 0.8)

par(old.par)
