SELECT
  CASE
    WHEN Discount = 0 THEN 'No Discount'
    WHEN Discount <= 0.10 THEN 'Low (0-10%)'
    WHEN Discount <= 0.20 THEN 'Medium (11-20%)'
    WHEN Discount <= 0.30 THEN 'High (21-30%)'
    ELSE 'Very High (30%+)'
  END AS Discount_Bucket,
  COUNT(*) AS Order_Count,
  ROUND(SUM(Sales), 2) AS Total_Sales,
  ROUND(SUM(Profit), 2) AS Total_Profit,
  ROUND(AVG(Profit), 2) AS Avg_Profit_Per_Order
FROM orders
GROUP BY Discount_Bucket
ORDER BY Avg_Profit_Per_Order DESC;