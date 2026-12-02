/*  JOINS */

--Retrieve all data from customers and orders in two different results

SELECT * 
FROM customers;

SELECT *
FROM orders;


--Get all customers along with their orders but only those who have placed an order
SELECT c.first_name, o.order_id
FROM customers AS c
INNER JOIN orders AS o
ON c.id = o.customer_id;


--Get all customers along with their orders including those without orders

SELECT c.first_name, o.order_id
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id;

SELECT c.first_name, o.order_id
FROM orders AS o
RIGHT JOIN customers AS c
ON c.id = o.customer_id;


--Get all customers along with their orders including orders without matching customers
SELECT c.first_name, o.order_id
FROM customers AS c
RIGHT JOIN orders AS o
ON c.id = o.customer_id;

SELECT c.first_name, o.order_id
FROM orders AS o
LEFT JOIN customers AS c
ON c.id = o.customer_id;



--Get all customers and orders
SELECT c.first_name, o.order_id
FROM customers AS c
FULL JOIN orders AS o
ON c.id = o.customer_id;