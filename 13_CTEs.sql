

-- Step 1: Find total Sales per customer
With CTE_Total_Sales AS
(
	select CustomerID,sum(Sales) as totalSales
	from Sales.Orders
	group by CustomerID
)
-- Step 2: Find Last Order date for each Customer
, CTE_LastOrderDate AS (
	select CustomerID, MAX(OrderDate) as recentOrderDate
	from Sales.Orders
	group by CustomerID
)
-- Step 3: Rank the Customers based on total Sales
, CTE_Ranks AS (
	select CustomerID, rank() over(order by totalSales desc) as ranking
	from CTE_Total_Sales
)
-- Step 4: Segment the customers based on the totalSales
, CTE_CustomerSegments AS(
	select customerID, 
		case 
			when totalSales > 100 then 'HIGH'
			WHEN totalSales > 50 then 'MEDIUM'
			else 'LOW'
		end as segments
	from CTE_Total_Sales
)
-- Main Query
select c.customerID, c.FirstName, c.LastName, cts.totalSales, cts2.recentOrderDate, cts3.ranking, cts4.segments
from Sales.Customers c
left join CTE_Total_Sales cts
on c.CustomerID = cts.CustomerID
left join CTE_LastOrderDate cts2
on c.CustomerID = cts2.CustomerID
left join CTE_Ranks cts3
on c.CustomerID = cts3.CustomerID
left join CTE_CustomerSegments cts4
on c.CustomerID = cts4.CustomerID;


------------------------------------------------------------------------------------------------------
										-- RECURSIVE QUERY --

-- Generate a sequence of numbers from 1 to 20
with Series as (
	select 1 as myNumber

	UNION ALL

	select myNumber + 1
	from Series
	where myNumber < 20
	-- where myNumber < 1000
	
)

select * from Series;
-- OPTION (MAXRECURSION 2000)  -- default limit is 100


-- Show the employee hierarchy by displaying each employee's level within the organisation
with Hierarchy as
(
	select 
		EmployeeID, FirstName, ManagerID, 1 as level
	from Sales.Employees
	where ManagerID is null

	union all

	select e.EmployeeID, e.FirstName, e.ManagerID, Level + 1
	from Sales.Employees e
	inner join Hierarchy h
	on e.managerID = h.EmployeeID
)
select *
from Hierarchy;