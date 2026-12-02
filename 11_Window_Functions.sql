
-- AGGREGATE WINDOW FUNCTIONS

--1. Find total sales across all orders
Select SUM(Sales) as Total_Sales
from Sales.Orders;


--2. Find the total sales for each product
Select ProductId, SUM(Sales) as Total_Sales
from Sales.Orders
group by ProductID


--3. Find the total sales for each product, additionally provide details like orderId and OrderDate
Select 
	ProductId,
	OrderDate,
	SUM(Sales) OVER(PARTITION BY ProductId) as TotalSales
from Sales.Orders
 

-- RANK WINDOW FUNCTIONS

--4. Rank each order based on their sales from highest to lowest
--additionally provide details such as order id and order date

select 
OrderID,
OrderDate,
Sales,
RANK() OVER(ORDER BY Sales DESC) as Rank
from Sales.Orders

--5. Rank the orders based on their sales from highest to lowest
select OrderID, ProductID, Sales, ROW_NUMBER() over(order by Sales desc) as SalesRank
from Sales.Orders



/* ROW_NUMBER() Use Cases */
-- 1. TOP-N Analysis: Analysis the top performers to do targeted marketing
-- 6. Find the top highest sales for each product
select *
from (
select OrderID, ProductID, Sales, ROW_NUMBER() OVER(PARTITION BY ProductID ORDER BY Sales DESC) as RowRank
from Sales.Orders
)t where RowRank = 1;

-- 2. BOTTOM-N Analysis : Helps analyse the underperformance to manage risks and do optimisations
-- 7. Find the lowest 2 customers based on their total sales
select * 
from (
	select CustomerID, SUM(Sales) as TotalSales, ROW_NUMBER() over(order by sum(sales)) as RowRank
	from Sales.Orders
	group by CustomerID
)t where RowRank < 3;

-- 3. Generate Unique IDs : To help paginating
-- 8. Assign Unique IDs to the rows of the 'OrdersArchive' Table
select 
row_number() over(order by orderid, orderdate) UniqueID,
*
from Sales.OrdersArchive;

-- 4. Identify Duplicates: 
-- 9. Identify the duplicate rows in table OrdersArchive and return a clean result
select * 
from (
	select ROW_NUMBER() over(partition by OrderID order by creationtime desc) rn,
	*
	from Sales.OrdersArchive
)t where rn = 1;

-----------------------------------------------------------------------------

select orderid, sales,
ntile(1) over(order by sales desc) as OneBucket,
ntile(2) over(order by sales desc) as TwoBucket,
ntile(3) over(order by sales desc) as ThreeBucket,
ntile(4) over(order by sales desc) as FourBucket
from Sales.Orders

-- segment all orders into 3 categories: high, medium and low sales
select 
orderid, 
sales,
ntile(3) over(order by sales desc)
from Sales.Orders


-- Find the products that fall within the highest 40% of the prices
select *, concat(distRank * 100, '%') DistRankPerc
from (
	select product, price, PERCENT_RANK() over(order by price desc) distRank
	from Sales.Products
)t where distRank <= 0.4;



-- VALUE WINDOW FUNCTIONS


-- Analyze the Month over Month(MoM) performace by finding the percentage change in the 
-- sales between current and previous months.
select
	MonthNum, TotalSales - PrevMonth as MoM,
	round(cast((TotalSales - PrevMonth) as float)/PrevMonth * 100, 1) as MoM_Perc
from (
	select 
		month(shipDate) as MonthNum,
		Sum(Sales) TotalSales,
		LAG(SUM(Sales)) over(order by month(shipDate)) as PrevMonth
	from Sales.Orders
	group by month(ShipDate)
)t

-- Analyze customer loyalty by ranking customers based on the avg no. of days b/w orders
select
	CustomerID, 
	AVG(DayDiff) as Loyalty, 
	dense_rank() over(order by 
								case 
									when AVG(DayDiff) is null then 1
									else 0
									end,
								avg(DayDiff) asc) LoyaltyRank
from (
	select 
		CustomerID,
		OrderDate,
		LEAD(OrderDate) over(partition by CustomerID order by OrderDate) as NextOrder,
		DATEDIFF(day, OrderDate,LEAD(OrderDate) over(partition by CustomerID order by OrderDate)) as DayDiff
	from Sales.Orders
)t
group by CustomerID

-- Find lowest and highest sales for each product
select
	ProductID,
	Sales,
	FIRST_VALUE(Sales) over(partition by ProductID order BY Sales ) as LowestSale,
	MIN(Sales) over(partition by ProductID) as LowestSale2,

	LAST_VALUE(Sales) over(partition by ProductID order BY Sales rows between current row and unbounded following) as HighestSale,
	FIRST_VALUE(Sales) over(partition by ProductID order BY Sales desc ) as HighestSale2,
	MAX(Sales) over(partition by ProductID) as HighestSale3

from Sales.Orders