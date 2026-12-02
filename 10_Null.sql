--Find the avg scores of the customers
select 
AVG(Score) AS AvgScore, 
AVG(COALESCE(Score, 0)) AS AvgScoreAfterNullRemoved
from Sales.Customers;

--Display the full name of customers in a single field and add 10 bonus points to their score
SELECT 
FirstName,
LastName,
COALESCE(FirstName, '') +' '+ COALESCE(LastName, '') AS FullName,
COALESCE(Score, 0) + 10 AS UpdatedScore
FROM Sales.Customers

--Sort the customers from lowest to highest scores, with NULLs appearing at last
SELECT CustomerID, Score
--Method 1 : Replace with large numbers
--COALESCE(Score, 999999)
--Method 2 : Use a flag
FROM Sales.Customers
ORDER BY CASE WHEN Score IS NULL THEN 1 ELSE 0 END, Score;

--NULL IF UseCase : 
--Find the Sales price for each order by dividing sales by quantity
SELECT OrderID, Sales, Quantity, Sales / NULLIF(Quantity, 0)
FROM Sales.Orders