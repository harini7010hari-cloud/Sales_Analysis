use [Amazon]

SELECT TOP 20* FROM [dbo].[Amazon_Cleaned];

SELECT COUNT(*) AS Total_Rows FROM [dbo].[Amazon_Cleaned];

SELECT 
    SUM(CASE WHEN [Amount] IS NULL THEN 1 ELSE 0 END) AS Null_Count
FROM [dbo].[Amazon_Cleaned];

SELECT [Category], SUM([Amount]) AS TotalSales
FROM [dbo].[Amazon_Cleaned]
GROUP BY [Category]
ORDER BY TotalSales DESC;

SELECT AVG([Amount]) AS AvgPrice FROM [dbo].[Amazon_Cleaned];

SELECT * FROM [dbo].[Amazon_Cleaned]
WHERE [Amount]> 1000;
