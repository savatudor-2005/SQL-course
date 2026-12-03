/*
Find the products that have a price
higher than the average price of all products
*/

--Main query
SELECT *
FROM (
	SELECT 
	ProductID,
	Price,
	AVG(Price) OVER () AvgPrice
	FROM Sales.Products
) t
WHERE Price > AvgPrice;


-- subquery
SELECT 
ProductID,
Price,
AVG(Price) OVER () AvgPrice
FROM Sales.Products