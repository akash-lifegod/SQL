/* Data Manipulation Language (DML) - INSERT, UPDATE and DELETE */

--Insert a row in customers
/*
INSERT INTO customers (id, first_name, country, score)
VALUES
	(6, 'Akash', 'India', NULL),
	(7, 'Aman', NULL, 100)
*/

/*
INSERT INTO customers (id, first_name, country, score)
VALUES (8, 'India', 'Nitai', NULL)
*/

/*
INSERT INTO customers
VALUES (9, 'Sameer', 'India', NULL)
*/


--Insert data from 'customers' into 'persons'
/*
CREATE TABLE persons (
	id INT NOT NULL, 
	person_name VARCHAR(50) NOT NULL,
	birth_date DATE,
	phone INT NOT NULL
	CONSTRAINT pk_persons PRIMARY KEY (id)
)
*/

/*
INSERT INTO persons (id, person_name, birth_date, phone)
SELECT id, first_name, NULL, 0
FROM customers
*/

--Change the score of customer 6 to 0
/*
UPDATE customers
SET score = 0
WHERE id = 6
*/

--Update all customers with a NULL score by setting there score to 0
/*
UPDATE customers
SET score = 0
WHERE score IS NULL
*/

--Delete all the customers with id > 5
/*
DELETE FROM customers
WHERE id > 5
*/

--Delete all the rows from table persons

--TRUNCATE TABLE persons

--SELECT * FROM persons