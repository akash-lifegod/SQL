/*          JOINING MULTIPLE TABLES              */



/*
Using SalesDB, Retrieve a list of all orders, along with the related customer, 
product, and employee details. For each order, display:
Order ID
Customer's name
Product name
Sales amount
Product price
Salesperson's name
*/

select o.OrderID,
c.FirstName ,
c.LastName,
p.Product,
o.Sales,
p.Price,
e.FirstName,
e.LastName
from Sales.Orders o
LEFT JOIN Sales.Customers c ON c.CustomerID = o.CustomerID
LEFT JOIN Sales.Products p ON p.ProductID = o.ProductID
LEFT JOIN Sales.Employees e ON e.EmployeeID = o.SalesPersonID
