SELECT
State,
ROUND(SUM(Profit),2) AS Profit
FROM orders
GROUP BY State
ORDER BY Profit DESC
LIMIT 10;