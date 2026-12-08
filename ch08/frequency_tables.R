df <- read.csv("iris.csv", sep = ";")
table(df$Species)                        # absolute frequencies
prop.table(table(df$Species))            # relative frequencies
prop.table(table(df$Species))["setosa"]
table(df$PetalWidth > 1.5)               # works on any vector
