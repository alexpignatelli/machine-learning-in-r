rm(list = ls())

df <- read.csv("iris.csv", sep = ";")

# With subset(): the columns are named directly
setosa.df <- subset(df, Species == "setosa")
narrow.df <- subset(df, SepalWidth < 3.1)
range.df <- subset(df, SepalWidth <= 3.1 & SepalWidth > 2.5)
two.columns.df <- subset(df, SepalWidth <= 3.1 & SepalWidth > 2.5 &
                           Species == "setosa")
print(c(nrow(setosa.df), nrow(narrow.df), nrow(range.df),
        nrow(two.columns.df)))

# With square brackets: a logical vector selects the rows
setosa.df <- df[df$Species == "setosa", ]
narrow.df <- df[df$SepalWidth < 3.1, ]
range.df <- df[df$SepalWidth <= 3.1 & df$SepalWidth > 2.5, ]
two.columns.df <- df[df$SepalWidth <= 3.1 & df$SepalWidth > 2.5 &
                       df$Species == "setosa", ]
print(c(nrow(setosa.df), nrow(narrow.df), nrow(range.df),
        nrow(two.columns.df)))

print(head(two.columns.df, 3))
