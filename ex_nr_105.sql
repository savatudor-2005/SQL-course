-- rank customers based
--on their total amount of sales

SELECT 
CustomerID,
SUM(Sales) total_sales
FROM Sales.Orders
GROUP BY CustomerID;

SELECT 
*,
RANK() OVER(ORDER BY total_sales DESC) as customer_ranking
FROM
	(
	SELECT 
	CustomerID,
	SUM(Sales) total_sales
	FROM Sales.Orders
	GROUP BY CustomerID
	) t