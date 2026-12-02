/*
create table students ( 
	studentid INT,
	 studentname NVARCHAR(255),
	 subject NVARCHAR(255),
	 marks INT,
	 testid INT,
	 testdate DATE
)

insert into students
values  (2, 'Max Ruin', 'Subject1', 63, 1, '2022-01-02'),
 (3, 'Arnold', 'Subject1', 95, 1, '2022-01-02'),
 (4, 'Krish Star', 'Subject1', 61, 1, '2022-01-02'),
 (5, 'John Mike', 'Subject1', 91, 1, '2022-01-02'),
 (4, 'Krish Star', 'Subject2', 71, 1, '2022-01-02'),
 (3, 'Arnold', 'Subject2', 32, 1, '2022-01-02'),
 (5, 'John Mike', 'Subject2', 61, 2, '2022-11-02'),
 (1, 'John Deo', 'Subject2', 60, 1, '2022-01-02'),
 (2, 'Max Ruin', 'Subject2', 84, 1, '2022-01-02'),
 (2, 'Max Ruin', 'Subject3', 29, 3, '2022-01-03'),
 (5, 'John Mike', 'Subject3', 98, 2, '2022-11-02')
*/

select * from students;


-- Write a query to retrieve all records from the students table, ordered by marks in
-- ascending order.
/*
select * from students
order by marks asc;
*/

-- all records from the students table, ordered by studentname in descending order
/*
select * from students
order by studentname desc;
*/

-- Write a query to add 5 marks to each student's marks and display the new result
/*
select * , marks + 5 as newResult
from students;
*/

-- Write a query to find the total marks obtained by students in Subject2
/*
select sum(marks) as sub2Total
from students 
where subject = 'subject2';
*/

--  Write a query to find students who did not take the test for Subject3.
/*
select distinct studentname
from students 
where studentname not in (
	select studentname from students where subject = 'Subject3'
)
*/

--  Write a query to find the total number of students.
-- select count(distinct studentid) as totalStudents from students

-- Write a query to find the average marks in Subject1.
/*
select cast(sum(marks) as decimal(10, 2))/count(*) as averageSub1Marks
from students
where subject = 'Subject1';
*/


-- Write a query to find the maximum marks scored by any student.
-- select max(marks) from students

-- Write a query to convert all student names to uppercase.
-- select distinct(upper(studentname)) from students

-- Write a query to find the length of each student's name
/*
select distinct(studentname) as name, len(studentname) as length
from students
*/

-- Write a query to extract the first 3 characters of the studentname column
/*
select studentname, left(studentname, 3)
from students
*/

-- Write a query to concatenate studentname and subject fields.
/*
select concat(replace(studentname,' ', ''), subject) as concatenation
from students
*/

-- Write a query to combine the results of Subject1 and Subject2 using UNION.
/*
select *
from students 
where subject = 'Subject1'
UNION
select *
from students 
where subject = 'Subject2'
*/

-- Write a query to combine the results of Subject1 and Subject2 using UNION ALL
/*
select *
from students 
where subject = 'Subject1'
UNION ALL
select *
from students 
where subject = 'Subject2'
*/

-- Write a query to find students whose names start with the letter 'J'
/*
select studentname from students 
where studentname like 'J%'
*/

-- Write a query to find students whose names end with 'Star'
/*
select studentname from students 
where studentname like '%Star'
*/

-- drop table students;