df <- read.csv("ml_example.csv", sep = ";")
dim(df)
head(df[, c("A", "B", "C", "Class")], 3)
as.numeric(df[1, c("A", "B", "C")])    # the first record as a point
