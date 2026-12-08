rm(list = ls())

# The points of the course example: two classes and one unknown point
points <- data.frame(
  X = c(3, -7, 11, 5, 4, -10, 5, -4, 8, 1, 6, -11, -8),
  Y = c(-1, 1, 9, 0, 10, 3, 2, 3, 11, 7, -1, 0, 6),
  Class = c("Class1", "Class2", "Class1", "Class2", "Class1", "Class2",
            "Class1", "Class2", "Class1", "Class2", "Class1", "Class2",
            "Class2"))
unknown <- c(2, 0)

# Euclidean distance of every point from the unknown one
points$Distance <- sqrt((points$X - unknown[1])^2 +
                        (points$Y - unknown[2])^2)
points <- points[order(points$Distance), ]
points$Distance <- round(points$Distance, 2)
print(head(points, 7), row.names = FALSE)

# Majority vote among the k nearest points
for (k in c(1, 3, 7)) {
  votes <- table(points$Class[1:k])
  print(paste0("k = ", k, ": ", paste(names(votes), votes, collapse = ", "),
               " -> ", names(votes)[which.max(votes)]))
}
