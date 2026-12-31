# Could one village reverse the raw voting gap?

The seven-point voting gap stays positive but can shrink to 0.23 percentage points under the most unfavorable deletion.

Assume 320 equally weighted respondents per group and 20 per village, as in the shared Sangli design. Enumerate all integer counts within half a percentage point of each printed rate, including ties. Delete 20 respondents from either group. With t successes initially, the remaining 300 have between max(0, t − 20) and min(t, 300) successes. Letting those 20 be any respondents covers every possible single village.

The raw gap can range from +0.23 to +10.31 percentage points. Of eleven Table 5 services, ration shops, self-help groups and welfare also retain their signs. The other eight admit a reversal. These are worst cases for each item separately. We lack the actual village totals and cannot recover the adjusted voting model. Item nonresponse or survey weights would require different bounds.

Run `Rscript --vanilla findings/f007_bounds/check.R`. [Results](results/bounds.csv) use proportions.

[Issue 15](https://github.com/in-rolls/quota_empowerment/issues/15)
