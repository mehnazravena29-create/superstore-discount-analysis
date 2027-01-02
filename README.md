# Superstore Sales Analysis: The Impact of Discounts on Profit

An analysis of retail sales data that answers one business question: **do large discounts reduce profit, and where is the impact greatest?**

**Live dashboard:** [View here](https://mehnazravena29-create.github.io/superstore-discount-analysis/)

## Problem

Retail stores offer discounts to drive sales, but not every discount is profitable. This project identifies the product categories and sub-categories most affected by large discounts, then proposes a discount policy.

## Data

- **Source:** Sample - Superstore (Kaggle)
- **Size:** 9,994 order lines from 5,009 unique orders
- **Main columns:** Order Date, Category, Sub-Category, Region, Sales, Discount, Profit
- **Summary:** total sales of 2,297,200.86, total profit of 286,397.02, overall margin of 12.5%
- **Note:** figures are calculated per order line, not per unique order

## Process

1. Checked data quality: no blank cells, all 9,994 order dates stored as valid dates, and 1 duplicate row (identical except for Row ID). The duplicate was kept because it has a negligible effect on the findings.
2. Added three helper columns in Excel:
   - `Bulan` (month): `=TEXT([@[Order Date]],"yyyy-mm")`
   - `Margin Profit` (profit margin): `=[@Profit]/[@Sales]`
   - `Kelompok diskon` (discount group): `=IF([@Discount]=0,"0%",IF([@Discount]<=0.2,"1-20%",">20%"))`
3. Built pivot tables and charts in Excel.
4. Reproduced the discount-group analysis in SQL (SQLite); the results matched the Excel pivot table.
5. Built an interactive web dashboard.

## Findings

**1. Discounts above 20% lose money in all three categories.**

| Category | 0% | 1-20% | >20% |
|---|---|---|---|
| Furniture | 58,133.08 | 14,795.95 | **-54,477.76** |
| Office Supplies | 130,506.11 | 39,124.83 | **-47,140.14** |
| Technology | 132,348.42 | 46,864.69 | **-33,758.16** |

Only 13.9% of order lines (1,393 of 9,994) had a discount above 20%, yet this group produced a net loss of 135,376, equivalent to 47% of total profit.

**2. Furniture has the lowest margin.** Its margin is just 2.5%, far below Office Supplies (17.0%) and Technology (17.4%). Across all discount levels, Tables (-17,725) and Bookcases (-3,473) lose money.

**3. Tables depend heavily on large discounts.** 55% of Tables order lines (176 of 319) had a discount above 20%, with an average loss of about 174 per line. Without a discount, Tables earned an average profit of about 184 per line.

**4. Technology has the largest loss per line.** The average loss per line at discounts above 20% was 197 for Technology, 101 for Furniture, and 69 for Office Supplies.

**5. Machines drive most of Technology's losses.** At discounts above 20%, Machines lost 29,555.35 across 53 order lines (about 558 per line), equal to about 88% of Technology's net loss in that group.

**6. Three sub-categories drive most of the loss.** At discounts above 20%, Binders (-38,510.50), Tables (-30,698.22), and Machines (-29,555.35) account for about 73% of the 135,376 net loss.

![Profit by discount group](grafik-profit-diskon.jpg)

## Recommendation

Test a maximum discount of 20%, starting with Binders, Tables, and Machines. Require special approval for discounts above that limit, and monitor profit, sales volume, and customer numbers during the trial.

## Limitations

- This analysis shows a **correlation**, not causation. Heavily discounted products may simply be harder to sell or more costly.
- Counts are based on order lines, not unique orders.
- This is a sample dataset, so the findings are an analytical exercise, not conclusions about a real business.

## Tools

Microsoft Excel, SQL (SQLite), and HTML, CSS, and JavaScript (dashboard built with AI assistance). Next step: build a Power BI dashboard.

## Repository Contents

- `Superstore_Analysis.xlsx`: data, pivot tables, and summary
- `analysis.sql`: SQL queries
- `index.html`, `style.css`, `script.js`, `data.js`: interactive dashboard
- `grafik-profit-diskon.jpg`: chart of profit by discount group
- `README.md`: this document

## Author

Mehnaz Ravena, LinkedIn: [Mehnaz Ravena](https://www.linkedin.com/in/mehnaz-ravena-108058325)
