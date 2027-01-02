-- Superstore discount analysis (SQLite)
-- Table: superstore (imported from Sample - Superstore.csv)
-- Discount groups: 0% (no discount), 1-20%, >20%
-- Note: counts are order rows, not unique orders.

-- 1. Data check (matches the Excel workbook)
-- Expected: 9994 rows, 5009 unique orders, sales 2297200.86, profit 286397.02
SELECT COUNT(*) AS jumlah_baris,
       COUNT(DISTINCT "Order ID") AS pesanan_unik,
       ROUND(SUM(Sales),2) AS total_sales,
       ROUND(SUM(Profit),2) AS total_profit
FROM superstore;

-- 2. Profit and margin per category
-- Expected margin: Technology 17.4%, Office Supplies 17.0%, Furniture 2.5%
SELECT Category,
       ROUND(SUM(Sales),2) AS sales,
       ROUND(SUM(Profit),2) AS profit,
       ROUND(100.0*SUM(Profit)/SUM(Sales),1) AS margin_persen
FROM superstore
GROUP BY Category
ORDER BY profit DESC;

-- 3. Profit by discount group and category
-- Expected: the >20% group loses money in all three categories
SELECT CASE WHEN Discount = 0 THEN '0%'
            WHEN Discount <= 0.2 THEN '1-20%'
            ELSE '>20%' END AS kelompok_diskon,
       Category,
       COUNT(*) AS baris,
       ROUND(SUM(Profit),2) AS profit
FROM superstore
GROUP BY kelompok_diskon, Category
ORDER BY Category, kelompok_diskon;

-- 4. Summary of each discount group
-- Expected: >20% = 1393 rows (13.9%), profit -135376.06, average -97.18 per row
SELECT CASE WHEN Discount = 0 THEN '0%'
            WHEN Discount <= 0.2 THEN '1-20%'
            ELSE '>20%' END AS kelompok_diskon,
       COUNT(*) AS baris,
       ROUND(100.0*COUNT(*)/(SELECT COUNT(*) FROM superstore),1) AS persen_baris,
       ROUND(SUM(Profit),2) AS profit,
       ROUND(AVG(Profit),2) AS rata_profit
FROM superstore
GROUP BY kelompok_diskon
ORDER BY profit DESC;

-- 5. Tables: average profit per row by discount group
-- Expected: 0% = +184.39 (72 rows), 1-20% = -4.28 (71 rows), >20% = -174.42 (176 rows)
SELECT CASE WHEN Discount = 0 THEN '0%'
            WHEN Discount <= 0.2 THEN '1-20%'
            ELSE '>20%' END AS kelompok_diskon,
       COUNT(*) AS baris,
       ROUND(AVG(Profit),2) AS rata_profit
FROM superstore
WHERE "Sub-Category" = 'Tables'
GROUP BY kelompok_diskon
ORDER BY kelompok_diskon;

-- 6. Sub-categories with the largest losses at discount >20%
-- Expected top: Binders -38510.50, Tables -30698.22, Machines -29555.35
SELECT "Sub-Category", COUNT(*) AS baris, ROUND(SUM(Profit),2) AS profit
FROM superstore
WHERE Discount > 0.2
GROUP BY "Sub-Category"
ORDER BY profit
LIMIT 5;

-- 7. Office Supplies at discount >20% (only two sub-categories appear)
-- Expected: Binders 613 rows -38510.50, Appliances 67 rows -8629.64
SELECT "Sub-Category", COUNT(*) AS baris, ROUND(SUM(Profit),2) AS profit
FROM superstore
WHERE Category = 'Office Supplies' AND Discount > 0.2
GROUP BY "Sub-Category"
ORDER BY profit;

-- 8. Technology at discount >20%
-- Expected: Machines 53 rows, -29555.35 (about -557.65 per row)
SELECT "Sub-Category", COUNT(*) AS baris,
       ROUND(SUM(Profit),2) AS profit,
       ROUND(AVG(Profit),2) AS rata_profit
FROM superstore
WHERE Category = 'Technology' AND Discount > 0.2
GROUP BY "Sub-Category"
ORDER BY profit;

-- 9. Machines: average profit per row by discount group
-- Expected: 0% = +935.79, 1-20% = +175.83, >20% = -557.65
SELECT CASE WHEN Discount = 0 THEN '0%'
            WHEN Discount <= 0.2 THEN '1-20%'
            ELSE '>20%' END AS kelompok_diskon,
       COUNT(*) AS baris,
       ROUND(SUM(Profit),2) AS profit,
       ROUND(AVG(Profit),2) AS rata_profit
FROM superstore
WHERE "Sub-Category" = 'Machines'
GROUP BY kelompok_diskon
ORDER BY kelompok_diskon;
