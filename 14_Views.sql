-- Find the running total sales for each month
-- USING CTEs --
/*
with CTE_Monthly_Summary as (
	select 
		DATETRUNC(MONTH, OrderDate) OrderMonth,
		SUM(Sales) TotalSales,
		COUNT(OrderID) TotalOrders,
		SUM(Quantity) TotalQuantity
	FROM Sales.Orders
	group by DATETRUNC(MONTH, OrderDate)
)
select 
	OrderMonth, TotalSales, SUM(TotalSales) over(order by OrderMonth) as RunningTotal
from CTE_Monthly_Summary
*/


                                              -- USING VIEWS --
                                            -- Creating a View --
/*
CREATE VIEW Sales.V_Monthly_Summary AS (
	select 
		DATETRUNC(MONTH, OrderDate) OrderMonth,
		SUM(Sales) TotalSales,
		COUNT(OrderID) TotalOrders,
		SUM(Quantity) TotalQuantity
	FROM Sales.Orders
	group by DATETRUNC(MONTH, OrderDate)
)
*/

-- DROP VIEW Sales.V_Monthly_Summary;

                                          -- Updating a view --
/*
IF OBJECT_ID('Sales.V_Monthly_Summary', 'V') IS NOT NULL
	DROP VIEW Sales.V_Monthly_Summary;
GO
CREATE VIEW Sales.V_Monthly_Summary AS (
	select 
		DATETRUNC(MONTH, OrderDate) OrderMonth,
		SUM(Sales) TotalSales,
		COUNT(OrderID) TotalOrders,
		SUM(Quantity) TotalQuantity
	FROM Sales.Orders
	group by DATETRUNC(MONTH, OrderDate)
)
*/