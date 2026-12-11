-- Step 1: find the total sales per customer
WITH CTE_Total_Sales AS 
(
SELECT 
	CustomerID,
	SUM(Sales) as TotalSales
FROM Sales.Orders
Group by CustomerID
)
-- Step 2: Find the last order date per customer
, CTE_Last_Order AS
(
	Select 
	CustomerID,
	MAX(OrderDate) AS Last_Order
	FROM Sales.Orders
	GROUP BY CustomerID
)
-- Step 3: Rank Customer based on total sales per 
-- customer
, CTE_Customer_Rank AS
(
SELECT
CustomerID,
TotalSales,
RANK() OVER(ORDER BY TotalSales DESC) AS CustomerRank
FROM CTE_Total_Sales
)
--STEP 4: Segment customers based on their total
-- sales
, CTE_Segment_Customers AS
(
SELECT 
CustomerID,
TotalSales,
CASE WHEN TotalSales > 100 THEN 'High'
	WHEN TotalSales > 50 THEN 'Medium'
	ELSE 'Low'
	END CustomerSegments
FROM CTE_Total_Sales

)
-- Main Query
SELECT 
c.CustomerID,
c.FirstName,
c.LastName,
cts.TotalSales,
clo.Last_Order,
ccr.CustomerRank,
csc.CustomerSegments
FROM Sales.Customers c
LEFT JOIN CTE_Total_Sales cts
ON cts.CustomerID = c.CustomerID
LEFT JOIN CTE_Last_Order clo
ON clo.CustomerID = c.CustomerID
LEFT JOIN CTE_Customer_Rank AS ccr
ON ccr.CustomerID = c.CustomerID
LEFT JOIN CTE_Segment_Customers AS csc
ON csc.CustomerID = c.CustomerID