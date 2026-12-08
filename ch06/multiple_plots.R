set.seed(123)
v <- rnorm(100000, mean = 3, sd = 2)
w <- rnorm(100000, mean = 2, sd = 2)

# Common breaks and x-axis limits make the two histograms comparable
common.breaks <- seq(floor(min(v, w)), ceiling(max(v, w)), by = 1)
x.limits <- range(common.breaks)

old.par <- par(mfrow = c(1, 2))   # 1 row, 2 columns; save the old settings
hist(v, breaks = common.breaks, xlim = x.limits)
hist(w, breaks = common.breaks, xlim = x.limits, col = "blue")
par(old.par)                      # restore the original layout
