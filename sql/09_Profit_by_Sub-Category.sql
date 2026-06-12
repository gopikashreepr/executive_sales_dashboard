SELECT
`Sub-Category`,
ROUND(SUM(Profit),2) AS Profit
FROM orders
GROUP BY `Sub-Category`
ORDER BY Profit ASC;