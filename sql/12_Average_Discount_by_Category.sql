SELECT
Category,
ROUND(AVG(Discount),2) AS Avg_Discount
FROM orders
GROUP BY Category;