out <- "findings/f005_odds/results"
dir.create(out, showWarnings = FALSE, recursive = TRUE)
x <- read.csv("reproduction/published/priebe-odds.csv")
cells <- stack(x[c("F1", "F2", "F3")])
result <- data.frame(
  outcome = rep(x$outcome, 3), column = cells$ind, printed = cells$values,
  possible_odds_ratio = is.finite(cells$values) & cells$values > 0
)
write.csv(result, "findings/f005_odds/results/priebe-odds.csv", row.names = FALSE)

library(testthat)
read_result <- function(name) {
  file <- paste0(name, ".csv")
  path <- file.path("findings/f005_odds/results", file)
  if (!file.exists(path)) path <- file.path("reproduction/results", file)
  read.csv(path)
}
test_that("the engagement cell is outside the odds ratio scale", {
  x <- read_result("priebe-odds")
  expect_equal(nrow(x), 45)
  bad <- subset(x, !possible_odds_ratio)
  expect_equal(bad$outcome, "Engagement")
  expect_equal(bad$column, "F2")
  expect_equal(bad$printed, -1.599)
})
