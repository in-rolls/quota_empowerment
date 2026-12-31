# Voting odds and probability

[Table 4, baseline and pp. 508, 511–512](https://doi.org/10.1080/13600818.2017.1298740) · Interpretation · [Earlier discussion](https://github.com/in-rolls/quota_spending_review/pull/20)

An odds ratio of 4.570 means 357% higher odds. The descriptive voting rates are 97% and 90%, a seven-point gap.

[Priebe (2017), pp. 508, 511–512](https://doi.org/10.1080/13600818.2017.1298740) interprets the baseline voting result as a 457% increase in likelihood in the next election. Tables 3A and 4 label the outcome voting in the last election. Odds are the probability divided by its complement.

At an illustrative 90% probability the odds are 9. Multiplying those odds by 4.57 gives a probability of 97.63%. Applying a 457% increase directly to 90% would give 501.3%, which is impossible. The 90% reference is an unadjusted group average. Recovering an average adjusted probability difference requires fitted values for the original respondents. The study compares leader sex and cannot by itself establish a causal quota effect.

[Printed cells](../../reproduction/published/priebe-vote.csv).

## Reproduce

From the root, follow the [baseline instructions](../../README.md#reproduce) and run `Rscript --vanilla findings/f002_vote/check.R`. The [script](check.R) rebuilds these results and runs the assertions at the end. The [baseline ledger](../../reproduction/exhibits.csv) distinguishes the source workflow from independent calculations.

[priebe-vote](results/priebe-vote.csv)
