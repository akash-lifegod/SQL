/*
CREATE TABLE Orders (
 oid INT PRIMARY KEY,
 cid INT,
 odate DATE,
 amt DECIMAL(10,2),
 status NVARCHAR(50)
 );

 INSERT INTO Orders VALUES
 (1, 101, '2023-01-01', 150.75, 'Completed'),
 (2, 102, '2023-01-02', 200.00, 'Pending'),
 (3, 101, '2023-01-05', 300.50, 'Completed'),
 (4, 103, '2023-01-06', 75.00, 'Cancelled'),
 (5, 104, '2023-01-07', 250.00, 'Completed'),
 (6, 102, '2023-01-08', 400.00, 'Completed'),
 (7, 105, '2023-01-09', 350.00, 'Pending');
*/


select * from Orders;

-- Write a query to find the order with the highest amount using a subquery.
select *, (select max(amt) from Orders) as Highest
from Orders;

--  List orders where the amount is greater than the average order amount
select *
from Orders
where amt > (select AVG(amt) from Orders)

--  Find all orders placed by the customer who placed the maximum total amount of orders.
select *
from Orders 
where cid in (
	select top 1 with ties cid
	from Orders 
	group by cid
    order by count(*) desc
)
order by cid

--  Write a query that shows each order and the total amount of all orders by that customer
select o.*,
	(select sum(amt) from Orders x where x.cid = o.cid) as totalAmt
from Orders o


select o.oid, o.cid, o.amt, o.status, o.odate, sum(o2.amt) as totalAmt
from Orders o
join Orders o2
on o.cid = o2.cid
group by o.oid, o.cid, o.amt, o.status, o.odate

-- Select orders with status 'Completed' and amount greater than the average amount of all
-- completed orders.
select *
from Orders
where status='Completed' and amt > (select avg(amt) from Orders where status='Completed')


-- Find customers who have placed orders with amounts greater than 300
select *
from Orders 
where cid in (select cid from Orders where amt>300)

-- Find customers who have placed orders with total amount greater than 300
select cid
from (
	select o.cid, (select sum(amt) from Orders x where x.cid = o.cid) as totalAmt
	from Orders o
	group by o.cid
)t
where totalAmt > 300

select cid
from Orders
group by cid
having sum(amt) > 300

--Display orders where orderdate is the latest for that customer
select oid
from Orders
where odate in ( 
	select max(odate) as orderdate
	from Orders
	group by cid
)

select oid
from Orders o
where odate = ( 
	select max(o2.odate) as orderdate
	from Orders o2
	where o.cid = o2.cid
)

-- Count the number of orders for customers who have more than one orders using a subquery
select cid, count(*) as orders
from Orders
group by cid
having count(*)>1

SELECT cid, COUNT(*) AS orders
FROM Orders
WHERE cid IN (
    SELECT cid
    FROM Orders
    GROUP BY cid
    HAVING COUNT(*) > 1
)
GROUP BY cid;

--  Write a query that lists customers who have at least one pending order.
select distinct cid
from Orders
where cid in (
	select cid 
	from Orders 
	where status = 'Pending'
)


--  Find orders where the amount is equal to the minimum amount within that orderʼs status
select oid
from Orders o
where amt = (
	select min(amt)
	from orders x
	where o.status = x.status
)


-- Write a query to display orders where the customer placed more than one order in the same month
SELECT *
FROM Orders o
where exists (
	select 1
	from Orders x
	where o.cid = x.cid and year(o.odate) = year(x.odate) and month(o.odate) = month(x.odate) and o.oid != x.oid
)


-- List all customers with their total number of orders and highest order amount
select distinct cid, count(*) over(partition by cid), max(amt) over(partition by cid)
from Orders



select distinct cid,
	(select count(*) from Orders x where o.cid = x.cid) as totalOrders,
	(select max(amt) from Orders x where o.cid = x.cid) as maxOrder
from Orders o

--  Find the second highest order amount using a subquery.
SELECT MAX(amt) AS second_highest_amt
FROM Orders
WHERE amt < (
    SELECT MAX(amt) FROM Orders
);

-- Select orders where their amount is greater than the sum of amounts for orders made on '2023-01-05'.
SELECT *
FROM Orders
WHERE amt > (
    SELECT SUM(amt)
    FROM Orders
    WHERE odate = '2023-01-05'
);


--  Write a query to find all orders that have an order amount less than every order placed by customer 101
select *
from Orders
where amt < (
	select min(amt)
	from Orders
	where cid = 101
)

-- Find all orders where the status is different from the status of any order placed by customer 104.
select *
from Orders
where status <> (
	select status 
	from Orders where cid = 104
)


-- Display orders where their orderdate is in the list of dates where at least two orders were placed
select *
from Orders
where odate in (
	select odate
	from Orders
	group by odate
	having count(*) > 1
)