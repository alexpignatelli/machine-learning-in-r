rm(list = ls())

# Six points, numbered as in the course slides
P <- rbind(c(0.422, 0.549), c(0.241, 0.431), c(0.359, 0.305),
           c(0.304, 0.175), c(0.100, 0.441), c(0.468, 0.320))
fit <- hclust(dist(P), method = "complete")
print(round(fit$height, 3))

# Rounded outline around a set of points: convex hull of circles of
# radius r centred on the points (larger r for later merges, so that
# each outline contains the outlines of the clusters it joins)
theta <- seq(0, 2 * pi, length.out = 60)
rounded.hull <- function(Q, r) {
  circles <- NULL
  for (i in 1:nrow(Q)) {
    circles <- rbind(circles, cbind(Q[i, 1] + r * cos(theta),
                                    Q[i, 2] + r * sin(theta)))
  }
  h <- chull(circles)
  return(circles[c(h, h[1]), ])
}

# Points belonging to the cluster created at each merge
members <- list()
for (step in 1:nrow(fit$merge)) {
  ids <- c()
  for (m in fit$merge[step, ]) {
    ids <- c(ids, if (m < 0) -m else members[[m]])
  }
  members[[step]] <- ids
}

par(mfrow = c(1, 2))
plot(P, pch = 16, asp = 1, axes = FALSE, xlab = "", ylab = "",
     xlim = c(0, 0.58), ylim = c(0.06, 0.66), main = "Nested clusters")
text(P, labels = 1:6, pos = 4, font = 2, offset = 0.25, cex = 0.85)
# Order of the merge written on the outline itself, on a white patch
# (the outlines are too close to each other to write it beside them)
on.line <- function(x, y, label) {
  w <- strwidth(label, cex = 0.9) / 2 + 0.006
  h <- strheight(label, cex = 0.9) / 2 + 0.006
  rect(x - w, y - h, x + w, y + h, col = "white", border = NA)
  text(x, y, label, col = "red", cex = 0.9, font = 2)
}
for (step in 1:nrow(fit$merge)) {
  outline <- rounded.hull(P[members[[step]], , drop = FALSE],
                          r = 0.025 + 0.016 * step)
  lines(outline)
  if (step == 1) {
    where <- outline[which.min(outline[, 2]), ]       # bottom
  } else if (step < nrow(fit$merge)) {
    where <- outline[which.max(outline[, 2]), ]       # top
  } else {
    where <- outline[which.max(outline[, 1]), ]       # right
  }
  on.line(where[1], where[2], step)
}
plot(fit, hang = -1, main = "Dendrogram", xlab = "", sub = "",
     ylab = "Distance")
par(mfrow = c(1, 1))
