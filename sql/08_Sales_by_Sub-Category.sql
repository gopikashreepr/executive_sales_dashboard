SELECT
`Sub-Category`,
ROUND(SUM(Sales),2) AS Sales
FROM orders
GROUP BY `Sub-Category`
ORDER BY Sales DESC;