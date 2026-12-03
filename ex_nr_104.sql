/*
Show the product ID, names, prices and 
total numer of orders
*/

SELECT *
FROM Sales.Orders;

SELECT 
ProductID,
Product,
Price,
	(
	SELECT
	COUNT(OrderID)
	FROM Sales.Orders as o
	WHERE p.ProductID = o.ProductID
	GROUP BY ProductID
	) AS total_orders
FROM Sales.Products as p;