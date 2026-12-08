rm(list = ls())

# The file must be in the working directory
df <- read.csv("iris.csv", sep = ";")

head(df)      # the first six records
nrow(df)      # number of records
ncol(df)      # number of fields
str(df)       # structure: the type of each column
