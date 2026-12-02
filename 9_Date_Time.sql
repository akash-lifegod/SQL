SELECT *
FROM Sales.Employees;

SELECT *
FROM Sales.Orders;

-- How many orders were placed each year ?
SELECT YEAR(OrderDate), COUNT(*) Nr_Of_Orders
FROM Sales.Orders
GROUP BY YEAR(OrderDate)


--How many orders were placed each month ?
SELECT DATENAME(month, OrderDate), COUNT(*) Nr_Of_Orders
FROM Sales.Orders
GROUP BY DATENAME(month, OrderDate)


--Show all orders that were placed in February
SELECT *
FROM Sales.Orders
WHERE MONTH(OrderDate) = 2


--Show CreationTime using the folloeing format : 
-- Day Wed Jan Q1 2025 12:34:56 PM
SELECT OrderId, CreationTime,
'Day '+FORMAT(CreationTime, 'ddd MMM')+ ' Q'+DATENAME(quarter, CreationTime)+' '
+FORMAT(CreationTime, 'yyyy hh:mm:ss tt') AS CustomFormat
FROM Sales.Orders


--Calculate the age of employees 
SELECT EmployeeID, BirthDate, DATEDIFF(year, BirthDate, GETDATE())
FROM Sales.Employees

--Find the avg shipping duration in days for each month
SELECT MONTH(OrderDate) AS ordermonth, AVG(DATEDIFF(day, OrderDate, ShipDate))
FROM Sales.Orders
GROUP BY MONTH(OrderDate)


--Find the number of days between each order and previous order
SELECT OrderDate, LAG(OrderDate) OVER (ORDER BY OrderDate) AS PrevDate, DATEDIFF(day, LAG(OrderDate) OVER (ORDER BY OrderDate), OrderDate)
FROM Sales.Orders