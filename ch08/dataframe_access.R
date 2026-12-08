df <- read.csv("iris.csv", sep = ";")
df$SepalLength[5]          # a column is a vector
df$SepalLength[5:8]
df[5, 2]                   # row and column indices, as for a matrix
df[5, "SepalLength"]       # row index and column name
column <- "SepalLength"
df[5, column]              # the column name stored in a variable
df[1:3, c("SepalLength", "Species")]
