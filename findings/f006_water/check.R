out <- "findings/f006_water/results"
dir.create(out, showWarnings = FALSE, recursive = TRUE)
x <- read.csv("reproduction/published/priebe-water.csv", colClasses = "character")
cells <- as.matrix(x[, -(1:2)])
values <- matrix(as.numeric(gsub("*", "", cells, fixed = TRUE)), nrow = nrow(x))
stopifnot(!anyNA(values))
# Search every pair so a single coincidentally repeated number is distinguishable
# from two outcomes with the same vector across the entire table.
pairs <- combn(nrow(x), 2)
result <- do.call(rbind, lapply(seq_len(ncol(pairs)), function(k) {
  a <- pairs[1, k]
  b <- pairs[2, k]
  equal <- values[a, ] == values[b, ]
  data.frame(first = x$outcome[a], second = x$outcome[b], matches = sum(equal),
             different_stars_on_matches = sum(equal & cells[a, ] != cells[b, ]))
}))
write.csv(result, "findings/f006_water/results/priebe-water.csv", row.names = FALSE)

library(testthat)
read_result <- function(name) {
  file <- paste0(name, ".csv")
  path <- file.path("findings/f006_water/results", file)
  if (!file.exists(path)) path <- file.path("reproduction/results", file)
  read.csv(path)
}
test_that("the water pair repeats five estimates with four star differences", {
  x <- read_result("priebe-water")
  expect_equal(nrow(x), choose(12, 2))
  y <- subset(x, matches > 0)
  expect_equal(y$first, "Improved water")
  expect_equal(y$second, "Water satisfaction")
  expect_equal(y$matches, 5)
  expect_equal(y$different_stars_on_matches, 4)
})
