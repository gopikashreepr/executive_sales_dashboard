SELECT
Category,
ROUND(
(SUM(Profit)/SUM(Sales))*100,
2
) AS Profit_Margin
FROM orders
GROUP BY Category
ORDER BY Profit_Margin DESC;