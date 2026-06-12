SELECT
Category,
ROUND(AVG(Profit),2) AS Avg_Profit
FROM orders
GROUP BY Category;