# Engagement odds ratio

[Table 4, specification 2, F2](https://doi.org/10.1080/13600818.2017.1298740) · Reporting · [Earlier discussion](https://github.com/in-rolls/quota_spending_review/pull/27)

[Priebe (2017), Table 4, p. 512](https://doi.org/10.1080/13600818.2017.1298740) gives 1.748, −1.599 and 1.253 for the three indicators in specification 2 on engagement over the past three years. The middle entry carries two significance stars. It compares women with a female leader from a different caste against those with a male leader from a different caste.

An odds ratio from an ordered logit is the exponential of a coefficient, so a finite coefficient gives a positive number. The script checks all 45 printed entries in this specification. Only this cell fails. Removing a minus sign and exponentiating a log coefficient would lead to opposite substantive interpretations. Leave this cell unresolved until the underlying regression is available.

[Printed cells](../../reproduction/published/priebe-odds.csv).

## Reproduce

From the root, follow the [baseline instructions](../../README.md#reproduce) and run `Rscript --vanilla findings/f005_odds/check.R`. The [script](check.R) rebuilds these results and runs the assertions at the end. The [baseline ledger](../../reproduction/exhibits.csv) distinguishes the source workflow from independent calculations.

[priebe-odds](results/priebe-odds.csv)
