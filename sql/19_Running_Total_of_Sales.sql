SELECT
State,
SUM(Sales) AS State_Sales,
SUM(SUM(Sales)) OVER(
ORDER BY SUM(Sales)
) AS Running_Total
FROM orders
GROUP BY State;