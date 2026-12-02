/*              SET Operations            */

--Combine the data from customers and employees table
Select FirstName, LastName from Sales.Customers
UNION
select FirstName, LastName from Sales.Employees


--Combine the data from customers and employees table including duplicates
Select FirstName, LastName from Sales.Customers
UNION  ALL
select FirstName, LastName from Sales.Employees


--Find the employees who are not customers at the same time
Select FirstName, LastName from Sales.Employees
EXCEPT
select FirstName, LastName from Sales.Customers


--Find Employees who are customers
Select FirstName, LastName from Sales.Employees
INTERSECT
select FirstName, LastName from Sales.Customers

--USE CASE : COMBINE INFORMATION
--Orders data are stored in different tables (Orders and OrdersArchive).
--Combine all orders data into one report without duplicates

SELECT * FROM Sales.Orders
UNION
SELECT * FROM Sales.OrdersArchive

--Best Practice
SELECT 'Orders' AS SourceTable
      ,[OrderID]
      ,[ProductID]
      ,[CustomerID]
      ,[SalesPersonID]
      ,[OrderDate]
      ,[ShipDate]
      ,[OrderStatus]
      ,[ShipAddress]
      ,[BillAddress]
      ,[Quantity]
      ,[Sales]
      ,[CreationTime] 
FROM Sales.Orders
UNION
SELECT 'OrdersArchive' AS SourceTable
      ,[OrderID]
      ,[ProductID]
      ,[CustomerID]
      ,[SalesPersonID]
      ,[OrderDate]
      ,[ShipDate]
      ,[OrderStatus]
      ,[ShipAddress]
      ,[BillAddress]
      ,[Quantity]
      ,[Sales]
      ,[CreationTime]
FROM Sales.OrdersArchive
ORDER BY OrderID
 