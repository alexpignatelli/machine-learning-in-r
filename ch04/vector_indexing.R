v <- c(1, 2, 3, 4, 4)
v[5]                         # read one component
v[2] <- -7                   # change one component
v
v[2:4]                       # read consecutive components
v[2:4] <- c(1, 2, 3)         # change consecutive components
v

v <- 1:15
v[c(1, 5, 7, 8, 11:15)] <- 10   # change non-consecutive components
v

v <- c(100, 101, 102, 103, 104)
v[-3]                        # all components except the third
v[-c(3, 4)]                  # all except the third and the fourth
v                            # v has not changed!
v <- v[-3]                   # to remove a component, reassign v
v
