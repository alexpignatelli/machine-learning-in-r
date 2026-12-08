X <- matrix(c(2, 3, 5, 1,
              4, 1, 7, 2,
              6, 0, 3, 8), 3, 4, byrow = TRUE)
X[2, 3]                   # x_23: row 2, column 3
sum(X[2, ])               # sum over j of x_2j: the second row
sum(X[, 3])               # sum over i of x_i3: the third column
sum(X)                    # double sum over all i and j
