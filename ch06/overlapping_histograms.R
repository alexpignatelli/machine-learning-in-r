# Synthetic data: two normal distributions with different means
set.seed(123)
values.one <- rnorm(1000, mean = 0, sd = 1)
values.two <- rnorm(1000, mean = 1, sd = 1)

# Common breaks: pretty() chooses "round" limits covering both samples
breaks <- pretty(range(c(values.one, values.two)), n = 20)

# Compute the histograms without drawing them
hist.one <- hist(values.one, breaks = breaks, plot = FALSE)
hist.two <- hist(values.two, breaks = breaks, plot = FALSE)

# Shared vertical scale
y.max <- max(hist.one$counts, hist.two$counts)

# Semi-transparent colours, so that the overlap remains visible
colour.one <- adjustcolor("blue", alpha.f = 0.4)
colour.two <- adjustcolor("red", alpha.f = 0.4)

plot(hist.one, col = colour.one, ylim = c(0, y.max),
     main = "Overlapping histograms", xlab = "Value", ylab = "Frequency")
plot(hist.two, col = colour.two, add = TRUE)

legend("topright", legend = c("Group 1", "Group 2"),
       fill = c(colour.one, colour.two))
