rm(list = ls())

euclidean.distance <- function(p, q) {
  return(sqrt(sum((p - q)^2)))
}

df <- read.csv("iris.csv", sep = ";")
measures <- df[, c("SepalLength", "SepalWidth", "PetalLength", "PetalWidth")]

# A new flower, whose species we do not know
new.flower <- c(6.1, 2.9, 4.9, 1.6)

# Distance between the new flower and each of the 150 records
distances <- numeric(nrow(measures))
for (i in 1:nrow(measures)) {
  distances[i] <- euclidean.distance(new.flower, as.numeric(measures[i, ]))
}

# The positions of the five smallest distances
nearest <- order(distances)[1:5]
print(data.frame(Record = nearest, Distance = round(distances[nearest], 3),
                 Species = df$Species[nearest]))
