rm(list = ls())

source("convolution.R")

# Draws a matrix as a grid of cells with its values
draw.matrix <- function(m, title, highlight = NULL, zlim = range(m)) {
  n <- nrow(m); p <- ncol(m)
  palette <- colorRampPalette(c("#2166AC", "white", "#B2182B"))(101)
  if (zlim[1] >= 0) palette <- gray.colors(101, start = 0.15, end = 0.97)
  plot(NA, xlim = c(0, p), ylim = c(0, n), asp = 1, axes = FALSE,
       xlab = "", ylab = "", main = title)
  for (i in 1:n) for (j in 1:p) {
    level <- round(100 * (m[i, j] - zlim[1]) / diff(zlim)) + 1
    rect(j - 1, n - i, j, n - i + 1, col = palette[level], border = "gray60")
    # white numbers on dark cells, black numbers on light cells
    dark <- sum(col2rgb(palette[level]) * c(0.299, 0.587, 0.114)) < 128
    text(j - 0.5, n - i + 0.5, m[i, j], cex = 1.4, font = 2,
         col = if (dark) "white" else "black")
  }
  if (!is.null(highlight)) {
    rect(highlight[2] - 1, n - highlight[1] - highlight[3] + 1,
         highlight[2] - 1 + highlight[3], n - highlight[1] + 1,
         border = "orange", lwd = 3)
  }
}

layout(matrix(1:3, nrow = 1), widths = c(8, 4, 6))
par(mar = c(0.5, 0.5, 2.5, 0.5))
draw.matrix(image.matrix, "Image (8 x 8)", highlight = c(2, 2, 3),
            zlim = c(0, 1))
draw.matrix(kernel, "Filter (3 x 3)", zlim = c(-1, 1))
draw.matrix(feature.map, "Feature map (6 x 6)", highlight = c(2, 2, 1),
            zlim = c(-3, 3))
layout(1)
par(mar = c(5, 4, 4, 2) + 0.1)
