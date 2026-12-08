rm(list = ls())

library(openxlsx)

# The first sheet of the file is read
df <- read.xlsx("iris.xlsx")
print(dim(df))
