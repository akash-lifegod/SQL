/*              STRING FUNCTIONS                      */

-- CONCAT()
--concatenate first_name and country
select concat(first_name, ' ', country) as name_country
from customers


--LOWER()
--convert first_name to lowercase
SELECT LOWER(first_name)
from customers

--UPPER()
SELECT UPPER(first_name)
from customers


--TRIM() and
--find first_name with leading or trailing spaces
SELECT first_name, LEN(first_name), LEN(TRIM(first_name)) 
FROM customers
WHERE first_name != TRIM(first_name)


--REPLACE()
SELECT '123-456-789' AS phone,
REPLACE('123-456-789', '-', '') AS clean_phone


--LEFT() and RIGHT()
SELECT first_name, LEFT(TRIM(first_name), 2), RIGHT(TRIM(first_name), 2)
FROM customers


--SUBSTRING()
--list of first_name removing the first char
SELECT first_name, SUBSTRING(TRIM(first_name), 2, LEN(first_name))
FROM customers