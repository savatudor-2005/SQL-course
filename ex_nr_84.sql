/*
Find the number of days between each order and previuos order
*/

SELECT 
LAG(OrderDate) OVER(ORDER BY OrderDate) PreviousOrder,
OrderDate,
DATEDIFF(day,LAG(OrderDate) OVER(ORDER BY OrderDate),OrderDate) DaysBetweenOrders
FROM Sales.Orders