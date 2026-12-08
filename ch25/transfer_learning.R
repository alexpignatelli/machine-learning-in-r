rm(list = ls())

library(torch)
library(torchvision)
source("cats_dogs_data.R")

set.seed(123)
torch_manual_seed(123)

train.ds <- cats.dogs.dataset(file.path(base.dir, "train"), augment = TRUE)
val.ds <- cats.dogs.dataset(file.path(base.dir, "validation"))
test.ds <- cats.dogs.dataset(file.path(base.dir, "test"))
print(c(train = length(train.ds), validation = length(val.ds),
        test = length(test.ds)))

# Mini-batches of 20 images
train.dl <- dataloader(train.ds, batch_size = 20, shuffle = TRUE)
# The training images without augmentation, to measure the accuracy
train.eval.dl <- dataloader(
  cats.dogs.dataset(file.path(base.dir, "train")), batch_size = 20)
val.dl <- dataloader(val.ds, batch_size = 20)
test.dl <- dataloader(test.ds, batch_size = 20)

# Convolutional part of VGG16, pre-trained on ImageNet, frozen
vgg16 <- model_vgg16(pretrained = TRUE)
for (p in vgg16$features$parameters) p$requires_grad_(FALSE)

# New head, initialized at random: the only part that is trained
net <- nn_module(
  initialize = function(features) {
    self$features <- features
    self$pool <- nn_adaptive_avg_pool2d(output_size = c(4, 4))
    self$head <- nn_sequential(
      nn_flatten(),
      nn_linear(512 * 4 * 4, 256),
      nn_relu(),
      nn_dropout(p = 0.5),
      nn_linear(256, 1)               # one output: the logit of "dog"
    )
  },
  forward = function(x) {
    self$head(self$pool(self$features(x)))
  }
)
model <- net(vgg16$features)

loss.function <- nn_bce_with_logits_loss()   # binary cross-entropy
optimizer <- optim_rmsprop(model$head$parameters, lr = 2e-5)

# Loss and accuracy of the model on the data of a data loader
evaluate <- function(model, dl) {
  model$eval()
  total.loss <- 0; correct <- 0; n <- 0
  coro::loop(for (batch in dl) {
    with_no_grad({
      logits <- model(batch$x)
      y <- batch$y
      total.loss <- total.loss + loss.function(logits, y)$item() * y$size(1)
      correct <- correct + ((logits > 0) == (y > 0.5))$sum()$item()
      n <- n + y$size(1)
    })
  })
  return(c(loss = total.loss / n, accuracy = correct / n))
}

# Training with early stopping: we keep the head with the lowest
# validation loss and stop after 3 epochs without improvements
max.epochs <- 15
patience <- 3
history <- data.frame()
best.loss <- Inf
for (epoch in 1:max.epochs) {
  model$train()
  coro::loop(for (batch in train.dl) {
    optimizer$zero_grad()
    loss <- loss.function(model(batch$x), batch$y)
    loss$backward()
    optimizer$step()
  })
  train.metrics <- evaluate(model, train.eval.dl)
  val.metrics <- evaluate(model, val.dl)
  history <- rbind(history, data.frame(
    epoch = epoch,
    train.loss = train.metrics[["loss"]], val.loss = val.metrics[["loss"]],
    train.acc = train.metrics[["accuracy"]],
    val.acc = val.metrics[["accuracy"]]))
  print(round(tail(history, 1), 4))
  if (val.metrics[["loss"]] < best.loss) {
    best.loss <- val.metrics[["loss"]]
    best.state <- lapply(model$head$state_dict(), function(t) t$clone())
    epochs.without.improvement <- 0
  } else {
    epochs.without.improvement <- epochs.without.improvement + 1
    if (epochs.without.improvement >= patience) break
  }
}
write.csv(history, "transfer_learning_history.csv", row.names = FALSE)

# The best head, evaluated only now on the test set
model$head$load_state_dict(best.state)
print(round(evaluate(model, test.dl), 4))
