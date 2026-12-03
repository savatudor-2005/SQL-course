/*
Show all customer details and find the total 
orders for each customer
*/

SELECT *,
(
	SELECT 
	COUNT(OrderID) 
	FROM Sales.Orders as o
	WHERE c.CustomerID = o.CustomerID
	GROUP BY CustomerID
) as total_orders
FROM Sales.Customers as c;


SELECT c.*,
o.total_orders 
FROM Sales.Customers as c
LEFT JOIN (
SELECT 
CustomerID,
COUNT(OrderID) as total_orders
FROM Sales.Orders
GROUP BY CustomerID
) o
ON c.CustomerID = o.CustomerID