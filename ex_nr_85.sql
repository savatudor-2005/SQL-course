--lowest and highest sales for each product
SELECT 
OrderID,
ProductID,
Sales,
FIRST_VALUE(Sales) OVER (Partition by ProductID ORDER BY Sales) LowestSales,
LAST_VALUE(Sales) OVER (Partition by ProductID ORDER BY Sales ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING) HighestSales,
Sales - FIRST_VALUE(Sales) OVER (Partition by ProductID ORDER BY Sales) SalesDifference

FROM Sales.Orders