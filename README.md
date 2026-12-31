# Political Reservation and Female Empowerment: Evidence from Maharashtra, India

[Priebe (2017), Oxford Development Studies](https://doi.org/10.1080/13600818.2017.1298740) · [Exhibit ledger](reproduction/exhibits.csv) · [Original source](https://doi.org/10.1080/13600818.2017.1298740)

**How did women’s participation and services differ with the sex of the village leader?** Table 4 reports a voting odds ratio of 4.570. The table reports 640 respondents. The supplied transcriptions support checks on the published comparisons. The survey records and regression covariance matrices remain unavailable.

**Coverage.** 9 numbered tables mapped. Selected cells from 6 tables are transcribed. Zero original models rerun. No author code or survey deposit located. This is a local assessment of the available materials. No native run is certified.

The [companion analysis](https://github.com/in-rolls/quota_village_services) uses the same Sangli survey. Count the village sample once.

## Findings

[PR 1](https://github.com/in-rolls/quota_empowerment/pull/1) records the baseline. Each check starts from that comparison. The ranking prioritizes consequences for the main claim, then secondary outcomes and reporting details. Unresolved explanations are listed separately.

| Rank | Finding and evidence | Implication |
|---|---|---|
| 1 | [Participation across caste groups](https://github.com/in-rolls/quota_empowerment/issues/2) · [PR 3](https://github.com/in-rolls/quota_empowerment/pull/3) · [Files](https://github.com/in-rolls/quota_empowerment/tree/f001_caste/findings/f001_caste) | Voting odds ratios are 5.57 for SC/ST women and 3.29 for other women. The uncertainty of their difference is unavailable. |
| 2 | [Voting odds and probability](https://github.com/in-rolls/quota_empowerment/issues/4) · [PR 5](https://github.com/in-rolls/quota_empowerment/pull/5) · [Files](https://github.com/in-rolls/quota_empowerment/tree/f002_vote/findings/f002_vote) | 4.570 implies 357% higher odds. Raw voting rates differ by seven percentage points. |
| 3 | [Subgroup counts and totals](https://github.com/in-rolls/quota_empowerment/issues/6) · [PR 7](https://github.com/in-rolls/quota_empowerment/pull/7) · [Files](https://github.com/in-rolls/quota_empowerment/tree/f003_groups/findings/f003_groups) | The printed asset split fails to recover 24 of 28 totals. The information row includes a binary mean of 1.47. |
| 4 | [Tests for service improvements](https://github.com/in-rolls/quota_empowerment/issues/8) · [PR 9](https://github.com/in-rolls/quota_empowerment/pull/9) · [Files](https://github.com/in-rolls/quota_empowerment/tree/f004_tests/findings/f004_tests) | None of eleven p-values matches a conventional two-sided respondent-level t-test with the printed group sizes. |
| 5 | [Engagement odds ratio](https://github.com/in-rolls/quota_empowerment/issues/10) · [PR 11](https://github.com/in-rolls/quota_empowerment/pull/11) · [Files](https://github.com/in-rolls/quota_empowerment/tree/f005_odds/findings/f005_odds) | −1.599 is outside the odds ratio scale. Its intended value cannot be recovered. |

### Open question

[Two water outcomes](https://github.com/in-rolls/quota_empowerment/issues/12) · [PR 13](https://github.com/in-rolls/quota_empowerment/pull/13) · [Files](https://github.com/in-rolls/quota_empowerment/tree/f006_water/findings/f006_water)

Five identical estimates have four different significance markers. The regression output is needed to identify any transcription error.

## Reproduce

Run `./reproduction/run.sh` with shasum and R to check the [transcribed cells](reproduction/published/) and rebuild the inventory. No microdata required. Each later check gives its own command.

Use the [recorded environment](reproduction/environment/versions.txt) and run commands from the repository root. [Coverage and tolerances](reproduction/README.md) · [Earlier review](https://github.com/in-rolls/quota_spending_review/tree/8317c790dac1be69b4662f7d05229618585f4b0d). The tag `upstream_v1` identifies the archive or intake manifest.
