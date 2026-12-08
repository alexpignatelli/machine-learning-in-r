# Builds the folders used in the chapter from the file images.tar.gz of
# the Oxford-IIIT Pet Dataset (photos of 12 cat breeds and 25 dog
# breeds, named Breed_number.jpg: cat breeds start with a capital letter,
# dog breeds with a lowercase letter)
untar("images.tar.gz")
files <- list.files("images", pattern = "\\.jpg$")

# Keep only the files that are real colour JPEG images
readable <- sapply(file.path("images", files), function(f) {
  img <- tryCatch(jpeg::readJPEG(f), error = function(e) NULL)
  !is.null(img) && length(dim(img)) == 3 && dim(img)[3] == 3
})
files <- files[readable]
is.cat <- substr(files, 1, 1) %in% LETTERS

# 2000 random images of each animal: 1000 for training, 500 for
# validation, 500 for test
set.seed(123)
base.dir <- "cats_and_dogs"
for (animal in c("cats", "dogs")) {
  chosen <- sample(if (animal == "cats") files[is.cat] else files[!is.cat],
                   2000)
  parts <- list(train = chosen[1:1000], validation = chosen[1001:1500],
                test = chosen[1501:2000])
  for (part in names(parts)) {
    folder <- file.path(base.dir, part, animal)
    dir.create(folder, recursive = TRUE, showWarnings = FALSE)
    file.copy(file.path("images", parts[[part]]), folder)
  }
}
