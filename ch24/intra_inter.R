rm(list = ls())

# Three compact, well separated clusters: small distances inside each
# cluster, large distances between clusters
set.seed(4)
centres <- rbind(c(1, 3), c(5, 5.2), c(6, 1.5))
cols <- c("deeppink3", "magenta", "turquoise3")
par(mar = c(0.2, 0.2, 0.2, 0.2))
plot(NA, xlim = c(-1, 8.6), ylim = c(-0.7, 6.8), asp = 1, axes = FALSE,
     xlab = "", ylab = "")
arrows(-0.9, -0.6, 8.3, -0.6, length = 0.1, col = "gray40")
arrows(-0.9, -0.6, -0.9, 6.7, length = 0.1, col = "gray40")
theta <- seq(0, 2 * pi, length.out = 200)
all.points <- list()
for (i in 1:3) {
  p <- cbind(centres[i, 1] + runif(8, -0.6, 0.6),
             centres[i, 2] + runif(8, -0.6, 0.6))
  all.points[[i]] <- p
  points(p, pch = 21, bg = cols[i], cex = 1.6)
  lines(centres[i, 1] + 1.15 * cos(theta), centres[i, 2] + 1.15 * sin(theta),
        col = "red", lwd = 2)
}
# An intra-cluster distance (cluster 1) and an inter-cluster distance
# (between clusters 2 and 3)
p1 <- all.points[[1]]
arrows(p1[1, 1], p1[1, 2], p1[2, 1], p1[2, 2], code = 3, length = 0.08,
       lwd = 2, col = "darkorange3")
q2 <- all.points[[2]][which.min(all.points[[2]][, 2]), ]
q3 <- all.points[[3]][which.max(all.points[[3]][, 2]), ]
arrows(q2[1], q2[2], q3[1], q3[2], code = 3, length = 0.08, lwd = 2,
       col = "darkorange3")
text(1.1, 0.75, "Intra-cluster distances\nare minimized", cex = 0.9)
text(6.5, 3.4, "Inter-cluster\ndistances are\nmaximized", cex = 0.9,
     adj = 0)
par(mar = c(5, 4, 4, 2) + 0.1)
