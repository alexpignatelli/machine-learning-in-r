rm(list = ls())

df <- read.csv("iris.csv", sep = ";")
species <- factor(df$Species)
the.colors <- c("forestgreen", "dodgerblue3", "saddlebrown")

old.par <- par(mfrow = c(1, 2))

# Supervised learning: every record has its label (the species)
plot(df$PetalLength, df$PetalWidth, pch = 21, bg = the.colors[species],
     xlab = "Petal length (cm)", ylab = "Petal width (cm)",
     main = "With labels")
legend("topleft", legend = levels(species), pt.bg = the.colors,
       pch = 21, bty = "n", cex = 0.8)

# Unsupervised learning: only the features are known
plot(df$PetalLength, df$PetalWidth, pch = 21, bg = "grey80",
     xlab = "Petal length (cm)", ylab = "Petal width (cm)",
     main = "Without labels")

par(old.par)
