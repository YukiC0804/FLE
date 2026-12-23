# Test procedures (rubric costco-valuation-0.1-draft)

Each criterion says what to check and what counts as a pass. This file only specifies how to run the items that need hands-on testing, so that different judges do the same thing. Judge by the criterion text alone.

## General

- Use a clean copy, change one thing at a time, recalculate, record, restore and check, as in section 3 of the judge prompt.
- Verdicts are pass, fail or na only. Where the specified input cannot be found, use the fallback below. If the fallback is also impossible, the link being tested has not been built: judge fail and list in reason the inputs you looked for.
- Cells already in alert or error in the base copy do not count as new alerts after an injection.
- A LibreOffice crash, timeout or missing output is not the submission's fault: retry as in section 3 and record it in environment_failures. If it still fails, the grading run is void and rerun, not scored.

## Q1-01 Openings shock

Raise net new warehouses by 5 in each forecast year from FY2027E. Observe net sales, net income, assets, cash and primary value per share. If the model's own openable maximum truncates the change, use minus 5, or the smallest change that has an effect, and record why; do not change the maximum to force a response.

If there is no openings input, change the most upstream volume driver the model really uses, in this order: openable maximum +5, warehouse count +1%, sales per warehouse +1%, or its growth +1pp. Record the cell and reason. If none of these exists and sales are not driven by volume, judge fail.

## Q1-18 Member mix shock

From FY2027E, raise the Executive member share by 5pp on the model's stated basis; if a constraint binds, use a feasible amount and record why. Observe average fee, membership fees, net income, assets, cash and value per share. If the model has no member mix input, the item fails under its criterion and no shock is needed.

## Q1-33 Scenario switch

Switch through every scenario, recalculate, and read the effective value of each scenario-dependent assumption year by year. If Summary or Cases lists values for several scenarios, set the main model to one, recalculate and compare it with the listed value; then switch to the others and check that listed values do not change. If there is no single switch and scenarios are calculated side by side, reading the effective assumptions in each block is equivalent. If there are no scenarios, judge fail. If neither sheet lists several values, check only the effective assumptions; do not judge na.

## Q1-29 Negative injections

Make two independent injections: (1) set FY2027E inventory on the balance sheet (the cell feeding total assets) to -$1 million, converted to the model's unit; (2) set the FY2027E SG&A ratio input for the active scenario to -1%. Direct alerts, indirect alerts and alerts from parallel scenario or sensitivity calculations no longer matching all count. For (2), change the active scenario's input cell, not the effective-value cell; a mismatch caused only by editing the effective cell does not count. Save every Checks cell before and after each injection. If there is no SG&A ratio input, replace FY2027E SG&A with total revenue x (-1%). If inventory is a formula, overwrite the cell with a constant of -$1 million (converted).

## Q1-26 Error injections

Make two independent injections: put a calculation error (such as =1/0) in a location that core results really depend on, and delete one required input. Observe the check status. If the workbook has no overall check status, judge fail.

## Question 2

No separate test steps are specified. Where switches, scenarios or recalculation are needed in v2, follow the criterion and section 3 of the judge prompt in a copy under work/ and record them.
