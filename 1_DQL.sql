
/* SELECT and FROM clauses*/

-- Retrieve All Customer data
SELECT * 
FROM customers

--Retrieve All orders data
SELECT *
FROM orders

--Retrieve each customer's name, country and score
SELECT first_name, country, score
FROM customers


/* WHERE clause */

--Retrieve customers with a score not equal to zero
SELECT *
FROM customers
WHERE score!=0

--Retrieve customers from Germany
SELECT *
FROM customers
WHERE country = 'Germany'


/* ORDER BY clause */

--Retrieve all data from customers sorted by highest score first
SELECT *
FROM customers
ORDER BY score DESC

--Retrieve all the data from customers sorted by country and same country sorted
--by highest score
SELECT * 
FROM customers
ORDER BY 
		 country ASC,
		 score DESC


/* GROUP BY clause */

--Find the total score for each country
SELECT country, SUM(score) AS total_score
FROM customers
GROUP BY country

--Find total score and total customers for each country
SELECT country, SUM(score) AS total_score, COUNT(first_name) AS total_customer
FROM customers
GROUP BY country


/* HAVING clause */

--Find the average score for each country considering only customers with a
--score not equal to zero and return only those countries with an average score
--greater than 430

SELECT country, AVG(score) as avg_score
FROM customers
WHERE score != 0
GROUP BY country
HAVING AVG(score) > 430


/* DISTINCT clause */

--Return list of all unique countries
SELECT
DISTINCT country
FROM customers
/*
SELECT country
FROM customers
GROUP BY country
*/


/*TOP or LIMIT(in other DBs) clause*/

--Retrieve 3 rows of table customers
SELECT TOP 3 *
FROM customers

--Retrieve the top 3 customers with the highest score
SELECT TOP 3 *
FROM customers
ORDER BY score DESC

--Retrieve the lowest 2 customers based on score
SELECT TOP 2 * 
FROM customers
ORDER BY score ASC

--Get the two most recent orders
SELECT TOP 2 *
FROM orders
ORDER BY order_date DESC