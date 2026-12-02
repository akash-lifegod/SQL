/* 
 CREATE TABLE Results (
 rid INT PRIMARY KEY,
 sid INT,
 sname NVARCHAR(255),
 marks INT,
 grade NVARCHAR(2),
 remarks NVARCHAR(255)
 );
 INSERT INTO Results VALUES
 (1, 101, 'Alice', 85, 'A', NULL),
 (2, 102, 'Bob', 45, 'D', 'Absent on day 1'),
 (3, 103, 'Charlie', 67, 'B', NULL),
 (4, 104, 'David', 92, 'A', 'Excellent'),
 (5, 101, 'Alice', 58, 'C', NULL),
 (6, 105, 'Eve', 39, 'F', 'Retest required'),
 (7, 106, 'Frank', 74, 'B', NULL),
 (8, 102, 'Bob', 81, 'A', 'Improved performance');
*/

select * from results;

-- For each exam record, create a new column ‘ResultStatus? displaying 'Pass' for 
-- marks ? 40 and 'Fail' otherwise.
select *, 
	case 
		when marks>=40 then 'Pass'
		else 'Fail'
	end as Status
from Results

--  Display marks and a CASE column that shows 'Absent' if remarks contains 'Absent', else
--  'Present'
select *,
	case 
		when remarks like '%Absent%' then 'Absent'
		else 'Present'
	end
from Results

drop table Results;