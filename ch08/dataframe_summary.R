df <- read.csv("iris.csv", sep = ";")
summary(df)

# Species is text: turned into a factor, it gets counted
df$Species <- factor(df$Species)
summary(df$Species)

# The summary of a column is a vector with names
s <- summary(df$SepalLength)
s
s["Min."]
s["Median"]
