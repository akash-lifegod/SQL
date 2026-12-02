select * from customers;
select * from orders;

--Get all customers who havent placed any orders
/* Left Anti Join*/
SELECT c.first_name, c.country, c.score
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id
WHERE o.customer_id IS NULL;


--Get all orders who dont have a matching customer
/* Right Anti Join*/
SELECT o.order_id, o.customer_id, o.order_date, o.sales
FROM customers AS c
RIGHT JOIN orders AS o
ON c.id = o.customer_id
WHERE c.id IS NULL;

SELECT o.order_id, o.customer_id, o.order_date, o.sales
FROM orders AS o
LEFT JOIN customers AS c
ON c.id = o.customer_id
WHERE c.id IS NULL;


/* Full Anti JOIN*/
--Find customers without orders and orders without customer
SELECT *
FROM customers c
FULL JOIN orders o
ON c.id = o.customer_id
WHERE c.id IS NULL OR o.customer_id IS NULL


--Get all customers along with their orders, but only for customers who placed 
--an order (without using INNER JOIN)
SELECT c.id, c.first_name
FROM customers c
LEFT JOIN orders o
ON c.id = o.customer_id
WHERE o.customer_id IS NOT NULL


--Generate all possible combinations of customers and orders
SELECT *
FROM customers
CROSS JOIN orders