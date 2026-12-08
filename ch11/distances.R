rm(list = ls())

euclidean.distance <- function(p, q) {
  return(sqrt(sum((p - q)^2)))
}

manhattan.distance <- function(p, q) {
  return(sum(abs(p - q)))
}

minkowski.distance <- function(p, q, power) {
  return(sum(abs(p - q)^power)^(1 / power))
}

# Two points of the plane and two points of space
P1 <- c(2, 3)
P2 <- c(4, 1)
Q1 <- c(2, 3, 2)
Q2 <- c(4, 1, 7)

print(euclidean.distance(P1, P2))
print(euclidean.distance(Q1, Q2))
print(manhattan.distance(Q1, Q2))
print(minkowski.distance(Q1, Q2, 1))     # the same as Manhattan
print(minkowski.distance(Q1, Q2, 2))     # the same as Euclidean
print(minkowski.distance(Q1, Q2, 3))

# R's dist() computes the distances between the rows of a matrix
points <- rbind(Q1, Q2)
print(dist(points))
print(dist(points, method = "manhattan"))
