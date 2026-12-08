rm(list = ls())

# An 8 x 8 grey-level image: a bright square (1) on a dark background (0)
image.matrix <- matrix(0, nrow = 8, ncol = 8)
image.matrix[3:6, 3:6] <- 1

# A 3 x 3 filter that responds to vertical edges (dark on the left,
# bright on the right)
kernel <- matrix(c(-1, 0, 1,
                   -1, 0, 1,
                   -1, 0, 1), nrow = 3, byrow = TRUE)

# The filter slides over the image: each output value is the sum of the
# products between the filter and the 3 x 3 patch below it
convolve <- function(image.matrix, kernel) {
  k <- nrow(kernel)
  n.out <- nrow(image.matrix) - k + 1
  m.out <- ncol(image.matrix) - k + 1
  output <- matrix(0, nrow = n.out, ncol = m.out)
  for (i in 1:n.out) {
    for (j in 1:m.out) {
      patch <- image.matrix[i:(i + k - 1), j:(j + k - 1)]
      output[i, j] <- sum(patch * kernel)
    }
  }
  return(output)
}
feature.map <- convolve(image.matrix, kernel)
print(feature.map)
