# Dataset of cat and dog images for torch
library(torch)

# Folder with the subfolders train, validation and test, each with the
# subfolders cats and dogs
base.dir <- "cats_and_dogs"

cats.dogs.dataset <- dataset(
  name = "cats_dogs_dataset",
  initialize = function(folder, img.size = 150, augment = FALSE) {
    cats <- list.files(file.path(folder, "cats"), full.names = TRUE)
    dogs <- list.files(file.path(folder, "dogs"), full.names = TRUE)
    self$files <- c(cats, dogs)
    self$labels <- c(rep(0, length(cats)), rep(1, length(dogs)))
    self$img.size <- img.size
    self$augment <- augment
  },
  .length = function() {
    length(self$files)
  },
  .getitem = function(i) {
    img <- jpeg::readJPEG(self$files[i])
    if (length(dim(img)) == 2) {
      img <- array(rep(img, 3), dim = c(dim(img), 3))  # grey -> 3 channels
    }
    # height x width x channels -> channels x height x width
    x <- torch_tensor(aperm(img, c(3, 1, 2)), dtype = torch_float())
    x <- nnf_interpolate(x$unsqueeze(1), size = c(self$img.size, self$img.size),
                         mode = "bilinear", align_corners = FALSE)$squeeze(1)
    if (self$augment) {
      # Data augmentation: random horizontal flip and brightness change
      if (runif(1) < 0.5) x <- x$flip(dims = 3)
      x <- torch_clamp(x * runif(1, 0.9, 1.1), min = 0, max = 1)
    }
    # Normalization with the means and standard deviations of ImageNet
    mean <- torch_tensor(c(0.485, 0.456, 0.406))$view(c(3, 1, 1))
    std <- torch_tensor(c(0.229, 0.224, 0.225))$view(c(3, 1, 1))
    x <- (x - mean) / std
    list(x = x, y = torch_tensor(self$labels[i], dtype = torch_float()))
  }
)
