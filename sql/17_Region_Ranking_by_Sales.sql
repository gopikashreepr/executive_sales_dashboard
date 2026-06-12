SELECT
Region,
SUM(Sales) AS Total_Sales,
RANK() OVER(
ORDER BY SUM(Sales) DESC
) AS Sales_Rank
FROM orders
GROUP BY Region;