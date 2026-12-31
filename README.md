# Political Reservation and Female Empowerment: Evidence from Maharashtra, India

[Priebe (2017), Oxford Development Studies](https://doi.org/10.1080/13600818.2017.1298740) · [Exhibit ledger](reproduction/exhibits.csv) · [Original source](https://doi.org/10.1080/13600818.2017.1298740)

**What can the published tables establish about women's participation?** This audit uses the printed cells. Table 4 describes voting in the last election. The text interprets the estimate as a 457% increase in the likelihood of voting in the next election.

| Published comparison | What it measures |
|---|---|
| Adjusted odds ratio of 4.570 | 357% higher odds |
| Voting rates of 97% and 90% | Seven percentage points apart before adjustment |

[Odds and probability](findings/f002_vote/README.md) explains why those numbers can coexist. The adjusted probability difference requires the underlying fitted values. The survey compares villages by leader sex, so the difference alone cannot identify a quota effect.

**Coverage.** 9 numbered tables mapped. Selected cells from 6 tables are transcribed. Zero original models rerun. No author code or survey deposit located. This is a local assessment of the available materials. No native run is certified.

The [companion analysis](https://github.com/in-rolls/quota_village_services) uses the same Sangli survey. Count the village sample once.

## Findings

[PR 1](https://github.com/in-rolls/quota_empowerment/pull/1) records the baseline. Each check starts from that comparison. The ranking prioritizes consequences for the main claim, then secondary outcomes and reporting details. Unresolved explanations are listed separately.

| Rank | Finding and evidence | Implication |
|---|---|---|
| 1 | [Participation across caste groups](https://github.com/in-rolls/quota_empowerment/issues/2) · [PR 3](https://github.com/in-rolls/quota_empowerment/pull/3) · [Files](findings/f001_caste/README.md) | Voting odds ratios are 5.57 for SC/ST women and 3.29 for other women. The uncertainty of their difference is unavailable. |
| 2 | [Voting odds and probability](https://github.com/in-rolls/quota_empowerment/issues/4) · [PR 5](https://github.com/in-rolls/quota_empowerment/pull/5) · [Files](findings/f002_vote/README.md) | 4.570 implies 357% higher odds. Raw voting rates differ by seven percentage points. |
| 3 | [Subgroup counts and totals](https://github.com/in-rolls/quota_empowerment/issues/6) · [PR 7](https://github.com/in-rolls/quota_empowerment/pull/7) · [Files](findings/f003_groups/README.md) | The printed asset split fails to recover 24 of 28 totals. The information row includes a binary mean of 1.47. |
| 4 | [Tests for service improvements](https://github.com/in-rolls/quota_empowerment/issues/8) · [PR 9](https://github.com/in-rolls/quota_empowerment/pull/9) · [Files](findings/f004_tests/README.md) | None of eleven p-values matches a conventional two-sided respondent-level t-test with the printed group sizes. |
| 5 | [Engagement odds ratio](https://github.com/in-rolls/quota_empowerment/issues/10) · [PR 11](https://github.com/in-rolls/quota_empowerment/pull/11) · [Files](findings/f005_odds/README.md) | −1.599 is outside the odds ratio scale. Its intended value cannot be recovered. |

### Open question

[Two water outcomes](https://github.com/in-rolls/quota_empowerment/issues/12) · [PR 13](https://github.com/in-rolls/quota_empowerment/pull/13) · [Files](findings/f006_water/README.md)

Five identical estimates have four different significance markers. The regression output is needed to identify any transcription error.

## Reproduce

Run `./reproduction/run.sh` with shasum and R to check the [transcribed cells](reproduction/published/) and rebuild the inventory. No microdata required. Each finding also gives its own command.

Use the [recorded environment](reproduction/environment/versions.txt) and run commands from the repository root. [Coverage and tolerances](reproduction/README.md) · [Earlier review](https://github.com/in-rolls/quota_spending_review/tree/8317c790dac1be69b4662f7d05229618585f4b0d). The tag `upstream_v1` identifies the archive or intake manifest.

Install R with testthat. After the baseline above succeeds, run every finding from the repository root. The loop stops at the first failed check.

```sh
for script in findings/*/check.R; do
  Rscript --vanilla "$script" || exit 1
done
```

### Bound village influence on voting and service gaps

[The seven-point voting gap stays positive but can shrink to 0.23 percentage points under the most unfavorable deletion.](findings/f007_bounds/README.md) · [Issue 15](https://github.com/in-rolls/quota_empowerment/issues/15)
