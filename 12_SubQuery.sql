-- Find the products that have higher than average price
select 
*
from (
	select 
	*,
	avg(price) over() AvgPrice
	from Sales.Products
)t where price > AvgPrice; 


-- Rank customers based on their total amount of sales
select 
	*, rank() over(order by totalSales desc) salesRank
from (
	select 
		CustomerID,
		Sum(Sales) totalSales
	from Sales.Orders
	group by CustomerID
)t 


-- Show the productID, names, prices and total number of orders
select 
	productID,
	product,
	price,
	(select count(*) from Sales.Orders) totalOrders
from Sales.Products


-- Show all customer details and find the total orders for each customer
select *
from Sales.Customers as c
full join (
	select CustomerID, Count(CustomerID) totalOrders
	from Sales.Orders
	group by CustomerID
) as o
on o.CustomerID = c.CustomerID


-- Find the products that have higher than average price
select *, (select AVG(price) from Sales.Products)
from Sales.Products
where price > (select avg(price) from Sales.products);


-- Show the details of orders made by customers in Germany
select *
from Sales.Orders
where CustomerID IN (select CustomerID from Sales.Customers where Country = 'Germany');


-- Find salaries of female employees whose salary is greater than any male employees
select *
from Sales.Employees
where Gender = 'F' and Salary > ANY (select Salary from Sales.Employees where Gender = 'M');


-- show all customer details and find the total orders for each customer
select *,
	(select count(*) totalOrders from Sales.Orders o where o.CustomerID = c.CustomerID)
from Sales.Customers c


-- Show the order details for the customers in Germany
select *
from Sales.Orders o
where exists (
	select 1
	from Sales.Customers c
	where Country = 'Germany' and o.CustomerID = c.CustomerID
)