df <- read.csv("iris.csv", sep = ";")
names(df)
names(df)[1] <- "ID"       # renames the first column
names(df)

# A new column computed from two existing ones
df$PetalArea <- df$PetalLength * df$PetalWidth
head(df, 3)
