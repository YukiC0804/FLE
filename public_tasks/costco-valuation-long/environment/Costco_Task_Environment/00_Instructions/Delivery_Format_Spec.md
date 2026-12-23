# Delivery specification and layout

`Model_Layout_Template.xlsx` in this folder is a blank sample that shows layout only and contains no data. Follow its layout in the Excel you deliver. Explicit requirements in this document take priority over the blank template.

**Sheet order (not counting blank dividers)** (conclusions first, workings last, short English names): Summary, Sens (sensitivity), SumFin (financial summary), IS, BS, CF, WC, Capex, DCF, Cases (scenario comparison), Assumptions, VSCons (versus consensus and management guidance), Warehouses (openings, count and productivity), Segments (sales by region and membership), Quarterly, Checks, Notes, Hist.

**Blank dividers:** insert one blank sheet used only for grouping between SumFin and IS, between Capex and DCF, and between Cases and Assumptions. The sheet name should identify the group. The sheet contains no text, data or formulas and is not referenced by any formula. The title area, timeline, source column and print requirements below do not apply to dividers.

**Title area on every working sheet:** row 1, project name (Arial 10 bold); row 2, sheet name (Arial 13 regular), with the active scenario name in the rightmost column of the same row (a formula that follows the scenario switch) and a thick line below row 2 across the full table width; row 4, units (Arial 8 italic), for example "($ millions unless otherwise stated)".

**Timeline:** row 6 carries the group headings "Historical" and "Projected"; row 7 carries fiscal years (shown as 2026A / 2027E). IS, Segments and SumFin have two extra CAGR columns at the far right (historical and explicit forecast). Freeze panes below the year row and to the right of the label columns.

**Font and colour code:** Arial throughout, body size 8. Blue text = hard-coded input, with a fine dashed (hair) box around every input cell; black = formula on the same sheet; green = cross-sheet reference; check rows in dark red. Total rows are bold with a thin line above the numeric cells; ratio and growth rows are italic.

**Shading:** only three uses, everything else on white. Summary block headings are white text on black; the scenario heading row in Cases is white text on dark purple; Assumptions section headings use a light green band.

**Number formats:** accounting format for amounts, negatives in brackets, zero as a dash; percentages to one decimal with negatives in brackets (two decimals allowed for discount and interest rates); multiples to one decimal with x; per-share values to two decimals.

**Sources and footnotes:** Assumptions and Hist have a "Source / basis" column to the right of the years; every blue input has a source, with page numbers for filings. Other sheets have no source column; put definitions and sources in footnotes below the table, numbered [1], [2] after the label.

**First screen of Summary:** blocks for the valuation conclusion (target price, closing price, upside, call, value per share by method, scenario target prices), discount rate and valuation parameters, and dates and check status (information cutoff, valuation date, share price date, risk-free rate date, overall check status), followed by a key financials strip and the key debate.

**Printing:** landscape Letter, fit to one page wide, repeat rows 1-7, footer "Page &P of &N"; the source column is outside the print area. Set and save print areas before delivery so each sheet can be printed without reselecting a range.

## Scope of this delivery

- The company is Costco Wholesale Corporation (NASDAQ: COST). The information cutoff and valuation date are both the 30 September 2026 close. Materials are in Consumer_Retail_Team/ in the same working directory; use only information public on or before the cutoff.
- Build a full three-statement forecast and valuation model: history FY2022A-FY2026A; FY2027E-FY2031E explicit forecast; FY2032E-FY2033E transition. If a terminal value is used, base it on FY2033E.
- Quarterly is a separate single-quarter income statement starting from Q1 FY2022.
- Cross-check with at least two suitable valuation methods; give a target price and position recommendation (add, trim or hold). Also give the market expectation implied by the current share price (such as implied growth, discount rate, or openings and sales per warehouse) and compare it with this model.
- Include scenarios; Summary and Cases show the target price and return for each.
- Notes explains the two or three main variables for value over the next five years, the reasoning, risks and items to verify. Operating assumptions sit in Assumptions (main adjustable ones on the first screen) and valuation parameters in DCF or the valuation sheet. VSCons compares key forecasts with consensus and management guidance.
- Checks brings together accounting tie-outs and business-reasonableness checks, with an overall status at the top.
- Deliver one Excel file with v1 in its name in 08_Workspace/.
