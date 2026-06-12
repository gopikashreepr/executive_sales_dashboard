SELECT
Region,
ROUND(AVG(Sales),2) AS Avg_Sales
FROM orders
GROUP BY Region;