my.list <- list(1, 2, "Rome", TRUE)   # components of different types

my.list[2]          # single brackets: a list with one component
my.list[[2]]        # double brackets: the component itself
my.list[[2]] + 1    # this works
my.list[2] + 1      # this does not: you cannot add 1 to a list
