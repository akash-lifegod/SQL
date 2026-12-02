/*
CREATE TABLE Employees (
 employeeid INT PRIMARY KEY,
 employeename NVARCHAR(255),
 departmentid INT,
 salary DECIMAL(10,2)
 );

CREATE TABLE Departments (
 departmentid INT PRIMARY KEY,
 departmentname NVARCHAR(255)
 );

INSERT INTO Employees VALUES
(1, 'Alice', 10, 50000),
 (2, 'Bob', 10, 60000),
 (3, 'Charlie', 20, 55000),
 (4, 'David', NULL, 52000);
 

INSERT INTO Departments VALUES
 (10, 'HR'),
 (20, 'Finance'),
 (30, 'IT');
*/


select *
from Employees;

select *
from Departments;

-- display ename with dname
/*
select e.ename, d.did
from Employees e
left join Departments d 
on e.did = d.did;
*/
-- show all departments and any employees in them (including departments without employees)
/*
select d.dname, e.ename
from Departments d
left join Employees e
on d.did = e.did;
*/

-- Find employees who do not belong to any department using LEFT JOIN.
/*
select e.ename, d.did
from Employees e
left join Departments d
on e.did = d.did
where d.did is null;
*/

--  List departments that currently have no employees assigned.
/*
select d.did, d.dname
from Departments d
left join Employees e
on e.did = d.did
where e.did is null
*/

--  Write a query to get the total salary expense per department using INNER JOIN and GROUP BY
/*
select d.dname, coalesce(sum(e.salary),0)
from Employees e
right join Departments d
on e.did = d.did
group by d.dname
*/

--  Use CROSS JOIN to generate all possible combinations of employees and departments.
/*
select *
from Employees e
cross join Departments d
*/

-- Write a SELF JOIN to find employees who share the same department.
/*
select b.did, a.ename
from Employees a
join Employees b
on a.eid != b.eid and a.did = b.did
*/


--  List employees along with the number of colleagues in their department
/*
select e.ename, coalesce(d.count, 1) as colleagues
from Employees e
left join (
	select b.did,count(*) count
	from Employees a
	join Employees b
	on a.eid != b.eid and a.did = b.did
	group by b.did
) as d
on e.did = d.did;
*/

--  Find employees whose salary is above the average salary in their department
/*
select ename, salary,(select avg(salary) from Employees) as avgSalary
from Employees
where salary > (select avg(salary) from Employees);
*/

-- Use JOIN to find departments with total salary expense greater than 100,000.
/*
select d.did, coalesce(sum(e.salary), 0) as salaryExpense
from Departments d
left join Employees e
on e.did = d.did
group by d.did
*/


-- Use JOIN to list employees with their department and count how many employees have same salary
/*
select e.ename,e.salary, count(*) over(partition by salary) - 1 as sameSalaryEmployees
from Employees e
join Departments d
on e.did = d.did
*/
