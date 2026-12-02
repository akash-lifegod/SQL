/*
CREATE TABLE EmpSales (
 eid INT,
 ename NVARCHAR(255),
 sdate DATE,
 amount DECIMAL(10,2),
 region NVARCHAR(50)
 );

 INSERT INTO EmpSales VALUES
 (1, 'Alice', '2023-01-01', 500.00, 'North'),
(2, 'Bob', '2023-01-02', 700.00, 'South'),
 (1, 'Alice', '2023-01-03', 600.00, 'North'),
 (3, 'Charlie', '2023-01-04', 400.00, 'East'),
 (2, 'Bob', '2023-01-05', 300.00, 'South'),
 (1, 'Alice', '2023-01-06', 800.00, 'North'),
 (3, 'Charlie', '2023-01-07', 500.00, 'East'),
 (4, 'David', '2023-01-08', 200.00, 'West');
*/

select * from empsales;

-- assign a unique row number to each sales record ordered by salesdate\
/*
select ROW_NUMBER() over(order by sdate) as uid, *
from empsales;
*/

-- rank employees based on salesamount in descending order
/*
select *, rank() over(order by amount desc)
from empsales;
*/

-- rank employees by region sales amount, showing no gaps in rank
/*
select *, DENSE_RANK() over(order by amount) as rank
from empsales
*/

-- Calculate the running total of salesamount for each employee ordered by salesdate
/*
select eid, sum(amount) over(partition by eid order by sdate rows between unbounded preceding and current row) runningTotal
from empsales
*/

-- Calculate the moving average of the last 3 sales amounts for each employee
/*
select eid, amount, avg(amount) over(partition by eid order by sdate rows between 3 preceding and current row)
from empsales
*/

-- Show the previous and next sales amount for each record for each employee
/*
select *, 
	LAG(amount) over(order by sdate) as lag,
	LEAD(amount) over(order by sdate) as lead
from empsales
*/

-- Assign sales quartiles to employees based on sales amount
/*
select *,
	ntile(4) over(order by amount) quartile
from empsales;
*/

--  Calculate the cumulative sum (running total) of sales by region ordered by salesdate.
/*
select *,
	sum(amount) over(partition by region order by sdate)
from empsales;
*/

-- Display each employeeʼs total sales over all records
/*
select ename, sum(amount) over(order by ename) as totalSale
from empsales
*/

-- Show the difference between current sales amount and the previous sale for each employee
/*
select sdate, amount, amount - coalesce(lag(amount) over(order by sdate), 0)
from empsales
*/

-- List all employees showing their first sale date
/*
select ename, FIRST_VALUE(sdate) over(partition by ename order by sdate)
from empsales
*/

-- Calculate the percentage of total sales contributed by each employee
/*
SELECT
    eid,
    ename,
    SUM(amount) AS total_sales,
    SUM(amount) * 100.0 / SUM(SUM(amount)) OVER () AS sales_percentage
FROM 
    empsales
GROUP BY
    eid,
    ename
ORDER BY
    sales_percentage DESC;
*/

--  Show top 2 sales records per region ordered by amount
/*
select eid, ename, amount, region
from (
    select *, ROW_NUMBER() over(partition by region order by amount) as rn
    from EmpSales
)t 
where rn <= 2
*/

--  Identify employees whose sales improved compared to the previous sale
/*
select ename,
    case
        when diff is null then 'Started'
        when diff > 0 then 'Improved'
        else 'Degraded'
    end improvement
from (
    select 
     ename,
     amount - lag(amount) over(partition by ename order by sdate) as diff
    from EmpSales
)t 
*/

--  identify the highest sale and sales count per day per region.
/*
SELECT 
    sdate,
    region,
    MAX(amount) AS HighestSale,
    COUNT(*) AS SalesCount
FROM 
    EmpSales
GROUP BY 
    sdate,
    region
ORDER BY 
    sdate, region;
*/