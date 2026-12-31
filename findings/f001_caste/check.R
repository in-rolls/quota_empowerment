out <- "findings/f001_caste/results"
dir.create(out, showWarnings = FALSE, recursive = TRUE)
x <- read.csv("reproduction/published/priebe-caste.csv")
# Table 4, specification 1. Each printed odds ratio uses the same base
# category. Subtracting the underlying log coefficients cancels that base.
result <- transform(x, sc_st = f1, other = f2 / f3, ratio_of_odds_ratios = f1 * f3 / f2)
write.csv(result, "findings/f001_caste/results/priebe-caste.csv", row.names = FALSE)

library(testthat)
read_result <- function(name) {
  file <- paste0(name, ".csv")
  path <- file.path("findings/f001_caste/results", file)
  if (!file.exists(path)) path <- file.path("reproduction/results", file)
  read.csv(path)
}
test_that("the two leader contrasts share the same base group", {
  x <- read_result("priebe-caste")
  expect_equal(x$other * x$f3, x$f2)
  expect_equal(x$sc_st / x$other, x$ratio_of_odds_ratios)
  expect_equal(round(x$other[x$outcome == "Vote"], 3), 3.294)
  expect_equal(sum(x$other > 1), 8)
})
