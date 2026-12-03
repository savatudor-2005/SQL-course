/*
Show the details of orders made by 
customers who are not in Germany
*/
SELECT CustomerID
FROM Sales.Customers
WHERE Country = 'Germany';

SELECT *
FROM Sales.Orders
WHERE CustomerID NOT IN (
	SELECT CustomerID
	FROM Sales.Customers
	WHERE Country = 'Germany'
)