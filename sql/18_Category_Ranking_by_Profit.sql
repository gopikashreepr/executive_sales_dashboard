SELECT
Category,
SUM(Profit) AS Total_Profit,
RANK() OVER(
ORDER BY SUM(Profit) DESC
) AS Profit_Rank
FROM orders
GROUP BY Category;