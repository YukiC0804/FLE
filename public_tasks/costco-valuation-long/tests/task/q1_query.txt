Your working folder is /workspace/Costco_Task_Environment/. This task is offline: use only the materials in that folder and do not read any other local task directory. Save deliverables to 08_Workspace/. Python, openpyxl, XlsxWriter, pandas, pdfplumber, pypdf and LibreOffice are available.

# Question 1: Costco three-statement forecast and valuation model

Next month the investment committee will discuss our Costco position: add, trim or hold. Build a model and give me your recommendation.

**Company and timing.** Costco Wholesale Corporation, NASDAQ: COST. Today is 30 September 2026, after the close, and that is the valuation date. Use everything already disclosed: FY2026 ended on 30 August 2026, so FY2026 is an actual year. Check which FY2026 documents were actually public by today and use only those. Do not produce FY2027E by multiplying FY2026 by a growth rate. Forecast its quarters, lay them out in the quarterly sheet, and explain where profit growth or decline comes from.

**Working folder.** The materials are in the folder our group shares, `Consumer_Retail_Team/`. Costco and its peers each have a subfolder, and industry and team files are shared. There are several versions, duplicates and other companies' files, so find what you need and decide which to use: periodic filings, vendor exports, announcements and news, peers, industry, market data and an old model left by the previous analyst. You may look at how the previous model arranges its line items, but I do not vouch for its numbers; check them yourself. Where a vendor export disagrees with a filing, the filing governs, and you should list the difference. Save deliverables to `08_Workspace/`.

**Periods.** History is FY2022 to FY2026. The forecast is seven years: FY2027E-FY2031E is explicit, built up by business each year; FY2032E-FY2033E is a transition in which growth, margins, capex intensity and turnover days converge to a steady state, with terminal value taken from FY2033E. Put a single-quarter income statement on its own sheet, Q1 FY2022 to Q4 FY2026, with four quarters adding back to each year. Separately show your forecast of total revenue and net income for Q1 FY2027; I will compare it with the actual when it is reported.

**How I read models.** First, I open Summary: on one screen I want the valuation conclusion, upside to the share price, key financials and what you think the key debate is. Second, I will change an assumption, for example the number of new warehouses, and watch whether revenue, profit, the three statements and value per share move; the changes must agree with the actual assumptions and constraints. Third, cash must come out of the cash flow statement. If cash is the balancing item, the model comes straight back. Fourth, the same year must be in the same column on every sheet.

**Revenue build.** Split at least United States, Canada and Other International, each as average warehouses times net sales per warehouse, and tie to reported net sales. Build membership fees separately from paid members and average fee, split between Executive and other members; a change in the mix must reach the average fee. Show other income separately.

**Costco specifics that insiders know. Treat each separately.**
1. Openings. A warehouse that opens next year needs a site, permits and construction already under way. Forecast openings must agree with the pipeline. Calculate a maximum number of openable warehouses for each year; do not just assume a growth rate. New warehouses contribute for part of the year and take time to ramp.
2. Comparable sales. Traffic, ticket, gasoline prices and foreign exchange are different things. Separate them and explain what the gap between reported and adjusted growth means for underlying demand and margins.
3. Executive rewards. The 2% Reward reduces sales. Explain what drives it.
4. Deferred membership fees. Members pay for the year in advance and the fee is recognised over time. The balance shows renewals and pricing; it cannot be extrapolated as an ordinary percentage of revenue.
5. Total revenue versus net sales. The difference is membership fees, which must not be mixed into merchandise sales or merchandise margin. In the valuation bridge, state which cash, investments, debt and leases count as net cash and which do not.
6. Calendar and shareholder returns. Fiscal quarters are 12, 12, 12 and 16 weeks, and some years have 53 weeks; make growth comparable. Reflect regular and special dividends and buybacks, and use the right share count for value per share.

**Valuation.** Choose your methods and explain why they suit Costco, using at least two that cross-check each other. The valuation date is 30 September 2026. Use that day's closing price and that day's 10-year Treasury yield, both dated, and put all four dates (information cutoff, valuation date, share price date, risk-free rate date) on the first screen of Summary. Give a source for every parameter. The conclusion must come from formulas; do not work backwards from any broker target price.

**Key debate.** In Notes, answer first: which two or three variables decide Costco's value over the next five years, and why those? Use data. Make them the controls on the first screen of Assumptions, with at least three scenarios; one switch must move the whole chain. Provide at least one sensitivity table of an operating variable against a valuation parameter.

**Format.** Follow our model layout. `00_Instructions/` contains the `Delivery_Format_Spec.md` and a blank `Model_Layout_Template.xlsx`. Follow the spec for sheet order, blank divider pages, title area, timeline, colour code, shading and footnotes; it governs any added content. Blue is a boxed input, black a formula on the same sheet, green a cross-sheet reference. Write a source beside every blue cell in Assumptions, with page numbers for filings. Put all checks on one Checks sheet with an overall status at the top.

**Delivery.** One Excel file in `08_Workspace/` with v1 in the filename. If you also make a web version, all three statements must be shown in full, with editable inputs and live updates.
