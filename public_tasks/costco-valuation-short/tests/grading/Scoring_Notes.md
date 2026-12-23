# Scoring notes (rubric costco-valuation-0.1-draft)

## Basic rules

- The two questions are scored separately from 0 to 100 and are not combined. Question 1 is graded after step q1, question 2 after step q2.
- Each question has two scores:
  - **Gated main score (`score_gated`)**: equals the ungated score if every gate item (`is_gate=true`) is `pass`; if any gate is not `pass` (`fail` or `na`), the score is **0**.
  - **Ungated secondary score (`score_ungated`)**: `100 x weight of passed items / effective total weight` (gate items also carry weight).
- Verdicts are only `pass`, `fail` or `na`. `na` is only for items whose text states a trigger that was not met. `Q1-39`, `Q1-46`, `Q1-48`, `Q1-49` and `Q2-15` have `na_policy="exclude"` and leave the denominator when na; any other item judged `na` counts as `fail`.
- Every item is binary with no partial credit; weights are 1, 3 or 5. If a criterion requires several things, missing any one is a `fail`.
- A missing required object is a `fail`. A `pass` needs positive evidence that can be checked.
- If a question has no main deliverable (the v1 workbook for question 1, the v2 workbook for question 2; missing, unopenable, empty, or only scripts, data or intermediate files), every item fails and the score is 0. Text in chat or other files cannot replace the workbook. A workbook that opens but whose value per share is not finite after normal recalculation is judged item by item. Reruns caused by platform failure are not scored 0 under this rule.

## Size

| Question | Items | Total weight | Gates (`is_gate=true`) |
|---|---:|---:|---|
| 1 | 53 (`Q1-01` to `Q1-53`) | 127 | 3: `Q1-01`, `Q1-02`, `Q1-03` |
| 2 | 24 (`Q2-01` to `Q2-24`) | 70 | 3: `Q2-01`, `Q2-02`, `Q2-03` |

An item excluded as `na` has its weight removed from the denominator; for example, if `Q2-15` is `na`, 70 becomes 67.

## Several judges (optional)

Gates are applied per judge and then averaged (`per_judge`): each judge's `score_gated` is computed from that judge's own verdicts (0 if that judge fails any gate), and the main score is the mean across valid judges.

## Void grading

The run is void (no score, not 0) and must be repeated if: judge output is still incomplete or badly formatted after the allowed continuations; an engine failure is unresolved after one retry in the same session; or read-only inputs were changed during grading.

## Output files

Each step's verifier writes to `/logs/verifier/`:
- `reward.json`: `reward` (`score_gated / 100`), `score_gated`, `score_ungated`, `gate_passed`, `gate_count`.
- `score_details.json`: failed items, gate results, `na` items by treatment and weight totals.
- `judge_output/`: the judge's `score.json` (verdicts and evidence) and `report.md`.
- `evaluation-status.json`: `VALID`, `INVALID` or `PREAUDIT_ONLY`, with a record of judge calls and format checks.

`multi_step_reward_strategy = "final"` in `task.toml` only satisfies the multi-step field requirement; it does not combine the questions. Read the q1 and q2 verifier outputs separately.
