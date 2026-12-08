rm(list = ls())

df <- read.csv("iris.csv", sep = ";")

boxplot(df$SepalWidth, horizontal = TRUE, xlab = "Sepal width (cm)",
        main = "Boxplot of the sepal width")

# The numbers behind the plot
stats <- boxplot.stats(df$SepalWidth)
print(stats$stats)     # whisker, Q1, median, Q3, whisker
print(stats$out)       # the points beyond the whiskers
