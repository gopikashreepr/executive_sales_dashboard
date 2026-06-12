SELECT
  Segment,
  COUNT(DISTINCT `Customer ID`) AS Customer_Count,
  ROUND(SUM(Sales), 2) AS Total_Sales,
  ROUND(SUM(Profit), 2) AS Total_Profit,
  ROUND(SUM(Profit) / SUM(Sales) * 100, 2) AS Profit_Margin_Pct
FROM orders
GROUP BY Segment
ORDER BY Total_Profit DESC;