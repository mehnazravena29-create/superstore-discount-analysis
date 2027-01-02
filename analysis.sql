
SELECT "Sub-Category", COUNT(*) AS baris, ROUND(SUM(Profit),2) AS profit
FROM superstore
WHERE Category = 'Office Supplies' AND Discount > 0.2
GROUP BY "Sub-Category"
ORDER BY profit;