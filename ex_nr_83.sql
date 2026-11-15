--Find the average shipping duration in days for each month

SELECT 
MONTH(OrderDate) AS OrderDate,
AVG(DATEDIFF(Day, OrderDate, ShipDate)) AS AvgShip
FROM Sales.Orders
Group by MONTH(OrderDate)