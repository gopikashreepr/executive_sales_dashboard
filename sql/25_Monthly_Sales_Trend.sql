SELECT
  YEAR(STR_TO_DATE(`Order Date`, '%d/%m/%Y')) AS Year,
  MONTH(STR_TO_DATE(`Order Date`, '%d/%m/%Y')) AS Month,
  ROUND(SUM(Sales), 2) AS Monthly_Sales,
  ROUND(SUM(Profit), 2) AS Monthly_Profit
FROM orders
GROUP BY Year, Month
ORDER BY Year, Month;