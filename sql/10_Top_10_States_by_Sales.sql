SELECT
State,
ROUND(SUM(Sales),2) AS Sales
FROM orders
GROUP BY State
ORDER BY Sales DESC
LIMIT 10;