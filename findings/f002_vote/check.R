out <- "findings/f002_vote/results"
dir.create(out, showWarnings = FALSE, recursive = TRUE)
x <- read.csv("reproduction/published/priebe-vote.csv")
# Illustrate the conditional odds ratio at the descriptive male-led rate.
# Computing the fitted average probability requires the original covariates.
out <- transform(x,
  raw_gap = female_raw - male_raw,
  odds_increase_percent = 100 * (odds_ratio - 1),
  implied_at_reference = plogis(qlogis(male_raw) + log(odds_ratio)),
  literal_claim = male_raw * (1 + claimed_percent / 100)
)
write.csv(out, "findings/f002_vote/results/priebe-vote.csv", row.names = FALSE)

library(testthat)
read_result <- function(name) {
  file <- paste0(name, ".csv")
  path <- file.path("findings/f002_vote/results", file)
  if (!file.exists(path)) path <- file.path("reproduction/results", file)
  read.csv(path)
}
test_that("priebe vote follows the printed comparison", {
  x <- read_result("priebe-vote")
  expect_equal(x$odds_increase_percent, 357)
  expect_equal(x$raw_gap, .07)
  expect_equal(x$implied_at_reference, 9 * 4.57 / (1 + 9 * 4.57))
  expect_gt(x$literal_claim, 1)
})
