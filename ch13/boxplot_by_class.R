rm(list = ls())

athletes <- read.csv("athletes.csv", sep = ";")
features <- c("Height", "Weight", "TopSpeed", "JerseyNumber")
the.colors <- c("orange", "forestgreen", "navy")

old.par <- par(mfrow = c(2, 2))
for (feature in features) {
  # the formula feature ~ Sport: one box for each sport
  boxplot(athletes[, feature] ~ athletes$Sport, col = the.colors,
          xlab = "Sport", ylab = feature,
          main = paste("Distribution of", feature))
}
par(old.par)
