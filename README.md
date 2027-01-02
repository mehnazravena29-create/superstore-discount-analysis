# Superstore Sales Analysis: The Effect of Discounts on Profit

A sales analysis of a retail store, done in Excel and SQL, to answer one business question: **do big discounts reduce profit, and where is the effect largest?**

## Problem

A retail store gives discounts to increase sales, but not every discount is profitable. This project looks for the product categories and sub-categories most affected by large discounts, and then suggests a discount policy to test.

## Data

- **Source:** Sample - Superstore (Kaggle)
- **Size:** 9,994 order rows from 5,009 unique orders
- **Main columns:** Order Date, Category, Sub-Category, Region, Sales, Discount, Profit
- **Summary:** total sales 2,297,200.86, total profit 286,397.02, overall margin 12.5%
- **Note:** numbers are counted per order row, not per unique order

## Process

1. Checked data quality (duplicates, missing values, date format). `TODO: write your data check result here`
2. Added three helper columns in Excel:
   - `Bulan` (month): `=TEXT([@[Order Date]],"yyyy-mm")`
   - `Margin Profit`: `=[@Profit]/[@Sales]`
   - `Kelompok diskon` (discount group): `=IF([@Discount]=0,"0%",IF([@Discount]<=0.2,"1-20%",">20%"))`
3. Built pivot tables: profit by category, profit by Furniture sub-category, and profit by discount group for each category.
4. Verified the pivot results with `SUMIFS` (Furniture profit = 18,451.27, the same as the pivot).
5. **Repeated the analysis in SQL (SQLite)** and compared it with Excel. Total rows, total profit, and profit by discount group match exactly. SQL was also used to look into sub-categories, which is harder to do from the pivot tables alone.
6. Built charts and wrote a summary of the findings.

## Findings

**1. Discounts above 20% lose money in all three categories.**

| Category | 0% | 1-20% | >20% |
|---|---|---|---|
| Furniture | 58,133.08 | 14,795.95 | **-54,477.76** |
| Office Supplies | 130,506.11 | 39,124.83 | **-47,140.14** |
| Technology | 132,348.42 | 46,864.69 | **-33,758.16** |

Only 13.9% of rows (1,393 of 9,994) have a discount above 20%, but this group loses 135,376 in total, which equals 47% of total profit.

**2. Furniture has the lowest margin.** Furniture's margin is only 2.5%, far below Office Supplies (17.0%) and Technology (17.4%). Two sub-categories cause this: Tables (-17,725) and Bookcases (-3,473). Chairs (+26,590) and Furnishings (+13,059) stay profitable.

**3. Tables are the most affected in Furniture.** 55% of Tables rows (176 of 319) have a discount above 20%, and each of those rows loses about 174 on average. Without a discount, a Tables row earns about 184 on average.

**4. Machines explain the Technology losses.** Technology loses about 197 per row at discounts above 20%, and almost all of it comes from Machines: 53 rows that lose about 558 each on average. Without a discount, a Machines row earns about 936 on average.

**5. The same pattern appears in other sub-categories.** Average profit per row falls sharply as discounts get bigger:

| Sub-category | No discount | Discount 1-20% | Discount >20% |
|---|---|---|---|
| Machines (Technology) | +935.79 | +175.83 | **-557.65** |
| Binders (Office Supplies) | +116.66 | +51.34 | **-62.82** |
| Tables (Furniture) | +184.39 | -4.28 | **-174.42** |

Binders and Machines are profitable overall, but they turn into losses on rows with big discounts.

![Profit by discount group](https://github.com/mehnazrvn/superstore-discount-analysis/blob/main/grafik-profit-diskon.jpg)


## Recommendation

Test a maximum discount of 20%, starting with Tables, Machines, and Binders. Require special approval for discounts above that limit, and monitor profit, sales volume, and customer numbers during the test.

[View the dashboard](https://mehnazrvn.github.io/superstore-discount-analysis/)

## Limitations

- This analysis shows a **relationship**, not a cause. Products with big discounts may simply be harder to sell or cost more.
- Counts are order rows, not unique orders.
- Machines has only 53 rows at discounts above 20%, so the result is sensitive to a few large transactions and should be confirmed with more data.
- The dataset is a sample, so these findings are a practice analysis, not conclusions about a real business.

## Tools

Microsoft Excel (pivot tables, `SUMIFS`, charts) and SQL (SQLite through DB Browser for SQLite). Next step: build a dashboard in Power BI.

## Repository contents

- `Superstore_Analysis.xlsx`: data, pivot tables, and summary
- `sql/superstore_queries.sql`: nine SQL queries with the expected results
- `images/`: screenshots of the charts and pivot tables
- `README.md`: this document

## Author

Mehnaz Ravena,
LinkedIn: [linkedin.com/in/mehnaz-ravena-108058325](https://www.linkedin.com/in/mehnaz-ravena-108058325)
