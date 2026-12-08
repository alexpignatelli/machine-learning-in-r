rm(list = ls())

vector.1 <- c("String1", "String2", "String3")
vector.2 <- c(12, 15, 20)
vector.3 <- c(TRUE, FALSE, FALSE)

# Stops the program if the vectors have different lengths
stopifnot(length(vector.1) == length(vector.2),
          length(vector.1) == length(vector.3))

# If we do not know how many rows there will be:
# an empty data frame with typed columns, then one rbind() per row
df <- data.frame(Field1 = character(0), Field2 = numeric(0),
                 Field3 = logical(0))
for (index in 1:length(vector.1)) {
  df.to.add <- data.frame(Field1 = vector.1[index],
                          Field2 = vector.2[index],
                          Field3 = vector.3[index])
  df <- rbind(df, df.to.add)
}
print(df)

# If we know the number of rows, we can create the data frame
# with its final size and fill in the rows
n <- length(vector.1)
dg <- data.frame(Field1 = character(n), Field2 = numeric(n),
                 Field3 = logical(n))
for (index in 1:n) {
  dg[index, ] <- list(vector.1[index], vector.2[index], vector.3[index])
}
print(identical(df, dg))
