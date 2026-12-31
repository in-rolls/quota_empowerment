# Two water outcomes

[Table 6, p. 515](https://doi.org/10.1080/13600818.2017.1298740) · Open · [Earlier discussion](https://github.com/in-rolls/quota_spending_review/pull/26)

[Priebe (2017), Table 6, p. 515](https://doi.org/10.1080/13600818.2017.1298740) uses a binary model for improved water access and an ordered model for satisfaction with the water source. The two rows have different meanings.

| Outcome | Leader | Leader with index 1 | Index 1 | Leader with index 2 | Index 2 |
|---|---:|---:|---:|---:|---:|
| Improved source | .583 | .586 | .792 | .615 | 1.026 |
| Satisfaction | .583* | .586* | .792** | .615* | 1.026 |

The script compares all 66 pairs among the twelve outcomes, column by column. Only this pair matches in any corresponding column, and it matches in all five. Different standard errors can produce different significance markers at the same rounded estimate. The comparison flags a possible reporting error. The printed table cannot determine which row, if either, needs replacing. Keep the access and satisfaction evidence separate pending regression output.

[Printed cells](../../reproduction/published/priebe-water.csv).

## Reproduce

From the root, follow the [baseline instructions](../../README.md#reproduce) and run `Rscript --vanilla findings/f006_water/check.R`. The [script](check.R) rebuilds these results and runs the assertions at the end. The [baseline ledger](../../reproduction/exhibits.csv) distinguishes the source workflow from independent calculations.

[priebe-water](results/priebe-water.csv)
