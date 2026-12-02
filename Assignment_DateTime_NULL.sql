/*
CREATE TABLE Attendance (
 aid INT PRIMARY KEY,
 sid INT,
 name NVARCHAR(255),
 inn DATETIME,
 out DATETIME,
 remarks NVARCHAR(255) NULL
 );

 INSERT INTO Attendance VALUES
 (1, 101, 'Alice', '2022-09-01 08:45:00', '2022-09-01 15:30:00', NULL),
 (2, 102, 'Bob', '2022-09-01 09:00:00', NULL, 'Sick'),
 (3, 103, 'Charlie', NULL, NULL, NULL),
 (4, 101, 'Alice', '2022-09-02 08:52:00', '2022-09-02 15:32:00', 'Late check-in'),
 (5, 102, 'Bob', '2022-09-02 09:05:00', '2022-09-02 12:00:00', 'Left early');
*/

select * from Attendance;


-- Write a query to display all records and show the day of the week for each check-in date.

select *, datename(weekday, inn) as day
from attendance;

--  Display only the records where either check-in or checkout is NULL.
select *
from attendance 
where inn is null or out is null;

-- Retrieve all records, replacing any NULL remarks with 'No remarks'
select *, isnull(remarks, 'no remarks')
from attendance 

--  List all students who checked in after 900 AM. Show student name, check-in time, and day
select name, inn, convert(date, inn) as day
from attendance
where inn is not null and convert(time, inn) > '09:00:00';


--  For each student, show the total number of days attended
select name,count(*)
from attendance
where inn is not null
group by name;

--  Calculate the total hours spent in the lab for each attendance record, displaying 0 if out is null
select aid, 
    ISNULL(DATEDIFF(MINUTE, inn, out) / 60.0, 0) AS total_hours
from attendance

--  Show records where the attendance remarks column is NULL.
select * from attendance
where remarks is null;

--Find students who never checked out
select * from Attendance where out is null;

-- Find students who have at least one missed attendance
SELECT DISTINCT name
FROM attendance
WHERE inn IS NULL

--  Write a query to display check-in date and time formatted as 'DD Mon YYYY, hh:mm AM/PM'.
select aid, sid, name, format(inn, 'dd MM yyyy hh:mm tt') as inside
from attendance

-- List all records for September 2022, sorted by check-in date and time.
SELECT *
FROM attendance
WHERE inn >= '2022-09-01' AND inn < '2022-10-01'
ORDER BY inn ASC;


--  Find average duration between check-in and checkout (in hours) for all records where both
-- are not null
select avg(datediff(minute,inn, out))/60.0
from attendance
where inn is not null and out is not null;


-- Show the earliest check-in and latest checkout time for each student.
select name, min(inn), max(out)
from attendance
where inn is not null and out is not null
group by name;

-- Display attendance records where the difference between check-in and checkout is less
-- than 4 hours
select *
from attendance
where datediff(minute, inn, out)/60.0 < 4


--  Write a query to count how many times each student was absent (check-in IS NULL) in
--  september 2022
select name, count(*)
from attendance
where inn is null
group by name;

-- Show all attendance records, replacing NULL check-in or checkout values with 'Not Provided'
select 
    aid, sid, name,
    ISNULL(CONVERT(varchar, inn, 120), 'Not Provided') AS inn,
    ISNULL(CONVERT(varchar, out, 120), 'Not Provided') AS out
from attendance

-- Return only the first 3 attendance records in September, skipping the first one.
SELECT *
FROM attendance
WHERE inn >= '2022-09-01' AND inn < '2022-10-01'
ORDER BY inn
OFFSET 1 ROW FETCH NEXT 3 ROWS ONLY;

--  Find all records for Thursday, showing check-in and day name.
select *, datename(weekday, inn)
from attendance
where datename(weekday, inn) = 'Thursday'

--  Show the percentage of attendance sessions where checkout is missing, grouped by student
SELECT 
    name,
    COUNT(*) AS total_sessions,
    SUM(CASE WHEN out IS NULL THEN 1 ELSE 0 END) AS missing_checkout_sessions,
    CAST(100.0 * SUM(CASE WHEN out IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5, 2)) AS missing_checkout_percentage
FROM 
    attendance
GROUP BY 
    name;

-- Compute the total hours attended across all sessions (excluding NULLs), grouped by student.
select name, sum(datediff(minute, inn, out)/60.0)
from attendance
group by name

