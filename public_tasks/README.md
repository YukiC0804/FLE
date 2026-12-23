# Costco valuation task (draft)

Two versions of one task, using the folder structure of Finance Last Exam's `maotai-valuation`:

- `costco-valuation-short/`: short brief
- `costco-valuation-long/`: detailed brief

Everything except the question 1 prompt and the version labels is identical. Question 1 asks for a model (v1); question 2 sends the boss's email and asks for v2 and a reply.

**Status: not ready to run.** Source files are missing and the rubric has open markers.

## Folder map

| Path inside each task | Contents | Status |
|---|---|---|
| `steps/q1/instruction.md`, `steps/q2/instruction.md` | Prompts | Ready |
| `environment/Costco_Task_Environment/00_Instructions/` | Format specification, blank Excel template | Ready |
| `environment/Costco_Task_Environment/Consumer_Retail_Team/` | Source files the AI works from | Only `_Team/` is filled |
| `steps/q2/workdir/` | Boss's email, added when question 2 starts | Ready |
| `tests/grading/` | Rubric, judge prompt, test procedures, scoring notes | Draft |
| `tests/grading_runtime/` | Grader scripts | Ready |
| `steps/*/solution/` | Reference answer | None (Moutai has none either) |

## Files to add

Add them under `Consumer_Retail_Team/` in **both** versions. `.gitkeep` files only keep empty folders in git; the Dockerfile removes them.

| Folder | What Moutai has there | Trap to plant |
|---|---|---|
| `Costco_COST/01_Periodic_Filings` | 24 annual and quarterly reports | Leave out anything published after 30 September 2026 |
| `Costco_COST/02_Historical_Financials` | 5 vendor exports | Old versions, one duplicate, figures that differ from filings |
| `Costco_COST/03_Announcements_and_News` | Announcements, news, internal notes | A note using an old membership fee |
| `Costco_COST/06_Market_Data` | Prices, rates, consensus | An out-of-date interest rate memo |
| `Costco_COST/07_Previous_Analyst_Model` | 4 flawed models and a handover note | Hard-coded profit, broken link, `#REF!`, old share count |
| `Walmart_WMT`, `Target_TGT`, `BJs_Wholesale_BJ`, `Kroger_KR`, `PriceSmart_PSMT` | Peer filings, exports, valuation snapshots | Different fiscal year-ends |
| `_Old_Comps` | Old peer summary | Out-of-date peer data |
| `_Industry` | Reports, old and new data compilations | A wrong FY2022 warehouse count (used by Q1-09) |

## What replaced the Moutai-specific parts

| Moutai | Costco |
|---|---|
| Volume capped by liquor distilled five years earlier | Openings capped by the warehouse pipeline |
| Direct sales share | Executive member share |
| Contract price increase | Membership fee increase |
| Dealer prepayments | Deferred membership fees |
| Consumption tax | 2% Reward |
| Finance-company interest kept out of liquor revenue | Membership fees kept out of net sales |
| Ex-factory, wholesale and retail prices | Traffic, ticket, gasoline and foreign exchange |
| Calendar years, first half actual | Fiscal years ending around 31 August; 12/12/12/16-week quarters |
| Email: volume +15%, direct 65%, price +10% | Email: net openings +50%, Executive 80%, fee +10% |

## Before use

1. Add the source files above.
2. Fill every rubric marker, in both the `.json` and `.md` files of both versions:

   ```bash
   grep -rn "\[\[FILL" public_tasks/costco-valuation-*/tests
   ```

3. Check that the "+50% openings" request really exceeds what the source files support; otherwise change the email.
4. Have a finance expert review the rubric, then change `0.1-draft` everywhere it appears.
5. Test with several models and adjust.
