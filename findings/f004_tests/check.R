out <- "findings/f004_tests/results"
dir.create(out, showWarnings = FALSE, recursive = TRUE)
# Table 5, p. 514. Permit rounding ties on either side and ignore the
# total column when testing the p-values, giving the paper extra latitude.
x <- read.csv("reproduction/published/priebe-tests.csv")
n <- 320
counts <- function(mean) which(abs((0:n) / n - mean) <= .005 + 1e-12) - 1L
binary <- function(k) rep(c(1, 0), c(k, n - k))
check <- function(female, male, p) {
  candidates <- expand.grid(f = counts(female), m = counts(male), pooled = c(TRUE, FALSE))
  probabilities <- mapply(function(f, m, pooled) {
    t.test(binary(f), binary(m), var.equal = pooled, alternative = "less")$p.value
  }, candidates$f, candidates$m, candidates$pooled)
  two <- 2 * pmin(probabilities, 1 - probabilities)
  feasible <- function(v) any(abs(v - p) <= .005 + 1e-12)
  data.frame(
    pairs = nrow(candidates) / 2, min_two = min(two), max_two = max(two),
    two_sided = feasible(two), female_lower = feasible(probabilities),
    female_higher = feasible(1 - probabilities)
  )
}
result <- cbind(x, do.call(rbind, Map(check, x$female, x$male, x$p)))
write.csv(result, "findings/f004_tests/results/priebe-tests.csv", row.names = FALSE)

library(testthat)
read_result <- function(name) {
  file <- paste0(name, ".csv")
  path <- file.path("findings/f004_tests/results", file)
  if (!file.exists(path)) path <- file.path("reproduction/results", file)
  read.csv(path)
}
test_that("priebe tests follows the printed comparison", {
  x <- read_result("priebe-tests")
  expect_equal(nrow(x), 11)
  expect_false(any(x$two_sided))
  expect_equal(sum(x$female_lower), 8)
  expect_equal(sum(x$female_higher), 1)
  expect_lt(x$max_two[x$service == "Self help groups"], .04)
  expect_true(all(x$min_two <= x$max_two))
})
