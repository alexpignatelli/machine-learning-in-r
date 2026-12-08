# Helper for the figures of the chapter: draws a fully connected network
# sizes: number of neurons per layer; weights: optional list of matrices
# (one per pair of layers, rows = neurons of the next layer, columns =
# neurons of the previous layer) whose values are written on the edges
draw.network <- function(sizes, cols = NULL, weights = NULL,
                         in.labels = NULL, out.labels = NULL,
                         label.pos = 0.3, radius = 0.13, edge.col = "gray55",
                         cex.w = 0.7, x.gap = 1.6, y.gap = 0.55,
                         xlim = NULL) {
  n.layers <- length(sizes)
  if (is.null(cols)) {
    cols <- c("lightskyblue", rep("aquamarine3", n.layers - 2), "sandybrown")
  }
  x <- (seq_len(n.layers) - 1) * x.gap
  y <- lapply(sizes, function(n) (seq_len(n) - (n + 1) / 2) * -y.gap)
  if (is.null(xlim)) xlim <- c(-1.2, max(x) + 1.2)
  ylim <- range(unlist(y)) + c(-0.4, 0.4)
  plot(NA, xlim = xlim, ylim = ylim, asp = 1, axes = FALSE, xlab = "",
       ylab = "")
  for (l in seq_len(n.layers - 1)) {
    for (i in seq_along(y[[l]])) for (j in seq_along(y[[l + 1]])) {
      segments(x[l], y[[l]][i], x[l + 1], y[[l + 1]][j], col = edge.col)
    }
  }
  # Weights written on the edges, on a white background (label.pos can
  # be one value or one value per pair of layers)
  if (!is.null(weights)) {
    label.pos <- rep(label.pos, length.out = n.layers - 1)
    for (l in seq_len(n.layers - 1)) {
      for (i in seq_along(y[[l]])) for (j in seq_along(y[[l + 1]])) {
        px <- x[l] + label.pos[l] * (x[l + 1] - x[l])
        py <- y[[l]][i] + label.pos[l] * (y[[l + 1]][j] - y[[l]][i])
        label <- format(weights[[l]][j, i])
        w <- strwidth(label, cex = cex.w, font = 2) / 2 + 0.03
        h <- strheight(label, cex = cex.w, font = 2) / 2 + 0.03
        rect(px - w, py - h, px + w, py + h, col = "white", border = NA)
        text(px, py, label, cex = cex.w, col = "black", font = 2)
      }
    }
  }
  theta <- seq(0, 2 * pi, length.out = 60)
  for (l in seq_len(n.layers)) for (i in seq_along(y[[l]])) {
    polygon(x[l] + radius * cos(theta), y[[l]][i] + radius * sin(theta),
            col = cols[l], border = "gray30")
  }
  if (!is.null(in.labels)) {
    text(x[1] - radius - 0.05, y[[1]], in.labels, pos = 2, cex = 0.85)
  }
  if (!is.null(out.labels)) {
    text(x[n.layers] + radius + 0.05, y[[n.layers]], out.labels, pos = 4,
         cex = 0.85)
  }
  invisible(list(x = x, y = y))
}
