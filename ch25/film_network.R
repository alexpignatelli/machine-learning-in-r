rm(list = ls())

source("draw_network.R")

# The first film of the table enters the input layer; the two output
# neurons are associated with the two classes
par(mar = c(0, 0, 0, 0))
pos <- draw.network(c(6, 7, 7, 6, 2),
                    in.labels = c("2022", "Moretti", "150", "Sci-Fi", "180",
                                  "92"),
                    out.labels = c("Flop", "Hit"), x.gap = 1.25,
                    radius = 0.12, xlim = c(-1.3, 6.2))
text(pos$x[1], min(pos$y[[1]]) - 0.45, "Input layer", cex = 0.85,
     col = "steelblue4")
text(mean(pos$x[2:4]), min(pos$y[[2]]) - 0.45, "Hidden layers", cex = 0.85,
     col = "darkgreen")
text(pos$x[5], min(pos$y[[5]]) - 0.45, "Output layer", cex = 0.85,
     col = "darkorange3")
par(mar = c(5, 4, 4, 2) + 0.1)
