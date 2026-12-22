# Inner join
# Left join 
# Right join 
# Full outer join 
# Cross join 

create Database joins;

use joins;

create table T1(
id int primary key,
name varchar(20)
);

insert into T1 values
(101, 'ram'),
(102, 'sham'),
(104, 'ravan'),
(106, 'shubham');

create table T2(
id int primary key,
salary int
);

insert into T2 values
(101, 50000),
(102,45000),
(103,85000),
(105,70000);

-- Inner join 
select T1.id, T1.name, T2.salary from T1 
inner join T2
on T1.id = T2.id;

-- Left join 

select * from T1
left join T2
on T1.id = T2.id;

-- Right outer join 

select * from T1
right join T2
on T1.id = T2.id;

-- Union

select * from T1
union
select * from T2;

-- Full outer join 

select * from T1
left join T2
on T1.id = T2.id

union

select * from T1
right join T2
on T1.id = T2.id;

-- Cross join 

select name, salary from T1
cross join T2
order by name;

create table tshirt(
color varchar(20)
);

insert into tshirt values
('red'),
('blue');

create table size_name(
size varchar(20)
);

insert into size_name values
('small'),
('medium'),
('large');

select color, size from tshirt
cross join size_name
order by color;

-- Practice Questions:

CREATE DATABASE DAY_4;

USE DAY_4;


CREATE TABLE employees (
    employee_id INT,
    employee_name VARCHAR(50),
    department_id INT
);

INSERT INTO employees VALUES
(1, 'Rahul', 101),
(2, 'Priya', 102),
(3, 'Amit', 103),
(4, 'Sneha', 104),
(5, 'Karan', 105);


CREATE TABLE departments (
    department_id INT,
    department_name VARCHAR(50)
);

INSERT INTO departments VALUES
(101, 'IT'),
(102, 'HR'),
(103, 'Finance'),
(106, 'Marketing'),
(107, 'Sales');









-- INNER JOIN — 5 Questions
-- Display the employee name and department name for all employees who have a matching department.
SELECT 
    e.employee_name,
    d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id;

-- Display the employee ID, employee name, and department name using INNER JOIN.
SELECT 
	e.employee_id,
    e.employee_name,
    d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id;

-- Display only the employees who work in the IT department.
-- Display the employees who work in the HR or Finance department.
-- Display the employee name and department ID for employees whose department exists in the departments table

-- LEFT JOIN — 5 Questions
-- Display all employees along with their department names.
-- Find employees who do not have a matching department.
-- Display employee_name, employee_id, and department_name for all employees.


-- 3. RIGHT JOIN — 5 Questions
-- Display all departments along with the employees working in them.
-- Display departments that do not have any employees.
-- Display employee_name and department_name using RIGHT JOIN.

-- FULL OUTER JOIN
-- Display all employees and all departments, including unmatched records.
-- Display employees without departments and departments without employees.

-- CROSS JOIN
-- Display every possible combination of employee_name and department_name.
-- Display employee_name and department_id from both tables using CROSS JOIN.