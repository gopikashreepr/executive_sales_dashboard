SELECT
  YEAR(STR_TO_DATE(`Order Date`, '%d/%m/%Y')) AS Year,
  ROUND(SUM(Sales), 2) AS Total_Sales,
  LAG(ROUND(SUM(Sales), 2)) OVER (ORDER BY YEAR(STR_TO_DATE(`Order Date`, '%d/%m/%Y'))) AS Prev_Year_Sales,
  ROUND(
    (SUM(Sales) - LAG(SUM(Sales)) OVER (ORDER BY YEAR(STR_TO_DATE(`Order Date`, '%d/%m/%Y'))))
    / LAG(SUM(Sales)) OVER (ORDER BY YEAR(STR_TO_DATE(`Order Date`, '%d/%m/%Y'))) * 100,
  2) AS YoY_Growth_Pct
FROM orders
GROUP BY Year;