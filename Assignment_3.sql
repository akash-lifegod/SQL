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

-- Write a query to group students by subject and show the total marks for each subject
/*
select subject, sum(marks)
from students
group by subject
*/

-- Write a query to display the average marks per testid for each subject
/*
select testid, AVG(marks)
from students
group by testid
*/

--  Write a query to count the number of students in each subject
/*
select subject, count(studentid) as count
from students
group by subject
*/

-- Write a query to find subjects that have a total marks greater than 200
/*
select subject, sum(marks)
from students
group by subject
having sum(marks) > 200
*/

-- Find the subjects where the average marks are more than 60
/*
select subject, avg(marks)
from students
group by subject
having avg(marks) > 60
*/

-- Write a query to find all the subjects where more than 3 tests have been taken
/*
select subject
from students
group by  subject
having count(testid) > 3
*/

-- Write a query to list all students and their marks in ascending order of marks
/*
select studentname, marks
from students
order by marks asc
*/

-- Write a query to display the students in descending order of marks within each subject.
/*
SELECT *
FROM students
ORDER BY subject, marks DESC;
*/

-- List all records sorted by testdate and marks in ascending order
/*
select *
from students
order by testdate, marks;
*/

-- Write a query to display student name and total marks, aliasing total marks as TotalScore.
/*
select studentname, sum(marks) as totalScore
from students
group by studentname
*/

-- Write a query to display the subject and the average marks, aliasing the average marks as AvgScore.
/*
select subject, avg(marks) as avgMarks
from students
group by subject
*/

-- Write a query to return the top 5 students with the highest marks.
/*
select top 5 studentname
from students
order by marks asc;
*/

-- Write a query to skip the first 3 rows and display the next 5 rows ordered by marks.
/*
select *
from students
order by marks
offset 3 rows fetch next 5 rows only;
*/

-- Retrieve the records of students who have taken more than one test, sorted by studentid
-- but limit the output to only the first 4 rows.
/*
SELECT TOP 4 *
FROM students
WHERE studentid IN (
    SELECT studentid
    FROM students
    GROUP BY studentid
    HAVING COUNT(testid) > 1
)
ORDER BY studentid
*/

-- Write a query to list studentname and total marks for students who scored more than 100
-- marks across all tests. Sort the result by total marks in descending order.
/*
select studentname, sum(marks) as total
from students
group by studentname
having sum(marks) > 100
order by sum(marks) desc
*/

-- Write a query to display the number of tests taken by each student, where the number of
-- tests is greater than 1, ordered by studentname.
/*
select studentname, count(studentname)
from students
group by studentname
having count(studentname) > 1
order by studentname
*/

--  Write a query to find the average marks for students who have taken multiple tests
/*
select studentname, avg(marks)
from students
where studentname in (
	select studentname
	from students
	group by studentname
	having count(studentname) > 1
)
group by studentname
*/

-- Find the students who have taken exactly two unique subjects and sort the results by
-- studentname.
/*
select studentname
from students
group by studentname
having count(subject) = 2
order by studentname;
*/

-- drop table students


