rm(list = ls())

us.arrests <- read.csv("USArrests.csv")
features <- us.arrests[, c("Murder", "Assault", "UrbanPop", "Rape")]
pca <- prcomp(scale(features))

# Points: the states in the plane of the first two components, labelled
# with their two-letter code (state.abb, built into R) so that the names
# do not overlap; arrows: the contribution of the original features
codes <- state.abb[match(us.arrests[, 1], state.name)]
biplot(pca, scale = 0, xlabs = codes, cex = 0.7)
