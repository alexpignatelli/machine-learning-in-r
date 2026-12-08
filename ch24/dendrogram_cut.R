rm(list = ls())

# The six points of the complete-linkage example
P <- rbind(c(0.422, 0.549), c(0.241, 0.431), c(0.359, 0.305),
           c(0.304, 0.175), c(0.100, 0.441), c(0.468, 0.320))
fit <- hclust(dist(P), method = "complete")

# Heights of the merges and the gaps between consecutive merges
heights <- fit$height
gaps <- diff(heights)
print(round(heights, 3))
print(round(gaps, 3))

# Cut in the middle of the largest gap
largest <- which.max(gaps)
cut.height <- (heights[largest] + heights[largest + 1]) / 2
groups <- cutree(fit, h = cut.height)
print(groups)

par(mar = c(2, 4, 4, 5))
plot(fit, hang = -1, main = "Cutting the dendrogram", xlab = "",
     sub = "", ylab = "Distance")
abline(h = cut.height, col = "red", lwd = 3)
arrows(6.35, heights[largest], 6.35, heights[largest + 1], code = 3,
       length = 0.06, col = "gray30", xpd = TRUE)
text(6.45, cut.height, "largest\ngap", pos = 4, cex = 0.8, xpd = TRUE)
par(mar = c(5, 4, 4, 2) + 0.1)
