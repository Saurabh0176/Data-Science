CREATE DATABASE company_db;

USE company_db;


CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    position VARCHAR(50),
    salary INT,
    joining_date DATE
);


INSERT INTO employees VALUES
(1,'Amit Sharma','IT','Developer',55000,'2021-01-15'),
(2,'Priya Patel','HR','HR Executive',42000,'2020-11-20'),
(3,'Rahul Verma','Finance','Accountant',48000,'2019-07-10'),
(4,'Sneha Kulkarni','IT','Data Analyst',60000,'2022-03-05'),
(5,'Rohit Singh','Sales','Sales Manager',52000,'2021-09-12'),
(6,'Neha Joshi','HR','Recruiter',40000,'2023-01-18'),
(7,'Vikas Mehta','IT','Developer',58000,'2020-05-30'),
(8,'Anjali Desai','Marketing','SEO Specialist',45000,'2021-06-25'),
(9,'Karan Shah','Finance','Financial Analyst',62000,'2018-08-14'),
(10,'Pooja Nair','IT','Tester',39000,'2022-02-10'),
(11,'Suresh Patil','Admin','Office Manager',47000,'2019-03-21'),
(12,'Riya Kapoor','IT','Developer',54000,'2020-12-01'),
(13,'Aditya Rao','Sales','Sales Executive',43000,'2021-04-19'),
(14,'Meena Iyer','Finance','Accountant',51000,'2018-10-10'),
(15,'Nikhil Jain','IT','System Admin',56000,'2019-09-15'),
(16,'Kavita Sharma','Marketing','Content Writer',41000,'2022-05-12'),
(17,'Arjun Gupta','IT','Data Scientist',75000,'2021-07-22'),
(18,'Divya Reddy','HR','HR Manager',68000,'2017-11-30'),
(19,'Manoj Kumar','Sales','Sales Executive',42000,'2020-06-18'),
(20,'Shweta Mishra','IT','UI Designer',47000,'2023-02-01'),
(21,'Deepak Yadav','Finance','Auditor',53000,'2019-01-09'),
(22,'Pallavi Patil','Marketing','Digital Marketer',46000,'2021-03-17'),
(23,'Varun Khanna','IT','Developer',59000,'2020-04-25'),
(24,'Tanvi Shah','HR','Recruiter',40500,'2022-07-13'),
(25,'Gaurav Singh','Sales','Sales Manager',61000,'2018-06-29'),
(26,'Rakesh Jain','Admin','Supervisor',44000,'2019-12-11'),
(27,'Komal Mehta','Marketing','Social Media Manager',47000,'2021-08-19'),
(28,'Sanjay Patel','Finance','Accountant',50000,'2017-05-16'),
(29,'Aarti Kulkarni','IT','Tester',38500,'2023-01-10'),
(30,'Nitin Sharma','IT','Developer',62000,'2020-09-22'),
(31,'Ritu Verma','HR','HR Executive',41500,'2021-11-11'),
(32,'Prakash Nair','Sales','Sales Executive',43000,'2019-02-02'),
(33,'Yogesh Patil','IT','System Engineer',57000,'2018-07-07'),
(34,'Kiran Desai','Marketing','Brand Manager',65000,'2017-03-14'),
(35,'Sonal Kapoor','Finance','Financial Analyst',63000,'2019-10-05'),
(36,'Harish Gupta','Admin','Clerk',36000,'2022-04-28'),
(37,'Bhavna Shah','IT','Developer',56000,'2020-01-20'),
(38,'Ajay Singh','Sales','Sales Executive',44000,'2021-02-16'),
(39,'Lata Joshi','HR','HR Manager',70000,'2016-12-30'),
(40,'Rohan Mehta','IT','Data Analyst',61000,'2022-09-09'),
(41,'Nisha Reddy','Marketing','SEO Specialist',45500,'2020-03-13'),
(42,'Akash Sharma','Finance','Accountant',49500,'2019-05-23'),
(43,'Seema Patil','Admin','Office Assistant',35000,'2023-01-05'),
(44,'Vivek Kumar','IT','Developer',64000,'2021-06-06'),
(45,'Preeti Iyer','HR','Recruiter',41000,'2022-08-18'),
(46,'Mohit Khanna','Sales','Sales Manager',67000,'2018-04-24'),
(47,'Rashmi Desai','Marketing','Content Writer',42000,'2020-10-10'),
(48,'Ankit Jain','Finance','Auditor',55000,'2019-06-12'),
(49,'Pankaj Yadav','IT','System Admin',58000,'2018-11-01'),
(50,'Swati Gupta','IT','Data Scientist',78000,'2021-12-15');


SELECT * FROM employees;

DELETE FROM EMPLOYEES
WHERE EMP_ID = 1;

COMMIT;

ROLLBACK;

select distinct position
from employees;




-- FIND THE SECOND HIGHEST SALARY

-- 1. Employees whose salary is greater than the average salary
select * from employees
where salary > (select avg(salary) from employees)
order by salary;

-- 2. Employee name and salary greater than minimum salary
select emp_name, salary from employees
where salary > (select min(salary) from employees)
order by salary;

-- 3. Employees whose salary is equal to maximum salary.
select * from employees
where salary = (select max(salary) from employees);

-- 4.Employees working in the same department as 'PRIYA PATEL'
select * from employees
where department =
(select department from employees where emp_name = 'PRIYA PATEL');

-- 5. Find employees who joined before Arjun Gupta.
select * from employees
where joining_date <
(select joining_date from employees where emp_name = 'ARJUN GUPTA');

-- 7. Highest-paid employee in each department
select * from employees
where salary =
(select max(salary) from employees)
group by department;

-- 8. Departments that have more employees than HR
select department , count(*) from employees
group by department
having count(*) >
(select count(department) from employees where department = 'HR');
-- 8. Employees who earn more than the average salary of IT department
-- 8. Employees whose salary is below the average salary of Finance department
-- 5. Employees whose salary is greater than 'Priya Patel'
-- 6. Newest employee(s) in the company
-- 6. Employees whose salary is higher than the average salary of the IT department
-- 7. Employees who have the same position as 'Riya Kapoor'
-- 8. Second highest salary
-- 9. Employees whose salary is less than average salary of Finance department