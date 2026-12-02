/* Data Definition Language - CREATE, ALTER and DROP*/

--Create a table called persons with columns id, person_name, birtg_date, phone
/*
CREATE TABLE persons(
	id INT NOT NULL, 
	person_name VARCHAR(50) NOT NULL,
	birth_date DATE,
	phone INT NOT NULL
	CONSTRAINT pk_persons PRIMARY KEY (id)
)
*/

--Add a new column email to the persons table
/*
ALTER TABLE persons
ADD email varchar(50) NOT NULL
*/

--Remove the column phone from the persons table
/*
ALTER TABLE persons
DROP COLUMN phone
*/

--Delete the table persons from the database
DROP TABLE persons
