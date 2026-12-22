CREATE DATABASE DAY1;

USE DAY1;

CREATE TABLE employees (
    id INT,
    name VARCHAR(50),
    department VARCHAR(20),
    salary INT,
    city VARCHAR(20)
);

INSERT INTO employees VALUES
(1, 'Rahul', 'Sales', 30000, 'Mumbai'),
(2, 'Priya', 'HR', 40000, 'Delhi'),
(3, 'Amit', 'IT', 60000, 'Pune'),
(4, 'Neha', 'Sales', 35000, 'Mumbai'),
(5, 'Rohan', 'IT', 55000, 'Delhi'),
(6, 'Sneha', 'HR', 45000, 'Pune'),
(7, 'Vikas', 'Finance', 50000, 'Bangalore'),
(8, 'Anjali', 'Marketing', 42000, 'Chennai'),
(9, 'Karan', 'IT', 65000, 'Hyderabad'),
(10, 'Pooja', 'Sales', 38000, 'Mumbai'),
(11, 'Arjun', 'HR', 47000, 'Delhi'),
(12, 'Meera', 'Finance', 52000, 'Pune'),
(13, 'Suresh', 'IT', 70000, 'Bangalore'),
(14, 'Kavita', 'Marketing', 43000, 'Chennai'),
(15, 'Manoj', 'Sales', 36000, 'Hyderabad'),
(16, 'Ritika', 'HR', 48000, 'Mumbai'),
(17, 'Deepak', 'Finance', 54000, 'Delhi'),
(18, 'Nisha', 'IT', 62000, 'Pune'),
(19, 'Sanjay', 'Marketing', 41000, 'Bangalore'),
(20, 'Aarti', 'Sales', 39000, 'Chennai'),
(21, 'Vivek', 'IT', 68000, 'Hyderabad'),
(22, 'Shreya', 'HR', 46000, 'Mumbai'),
(23, 'Gaurav', 'Finance', 56000, 'Delhi'),
(24, 'Komal', 'Marketing', 44000, 'Pune'),
(25, 'Akash', 'IT', 72000, 'Bangalore'),
(26, 'Divya', 'Sales', 37000, 'Chennai'),
(27, 'Nitin', 'Finance', 58000, 'Hyderabad'),
(28, 'Isha', 'HR', 49000, 'Mumbai'),
(29, 'Yash', 'IT', 75000, 'Delhi'),
(30, 'Tanvi', 'Marketing', 45000, 'Pune');`










-- 1. Show employees who work in Sales department.
SELECT * FROM EMPLOYEES
WHERE DEPARTMENT = 'SALES';

-- 2. Show employees whose salary is greater than 40000.
SELECT * FROM EMPLOYEES
WHERE SALARY > 40000;

-- 3. Show employees who live in Mumbai.
SELECT * FROM EMPLOYEES
WHERE CITY = 'MUMBAI';

-- 4. Show employees WHO salary IS less than 45000.
SELECT * FROM EMPLOYEES
WHERE SALARY < 45000;

-- 5. Display all employees who are from Mumbai.
SELECT * FROM EMPLOYEES
WHERE CITY = 'MUMBAI';

-- 6. Find all employees whose salary is greater than 50,000.
SELECT * FROM EMPLOYEES
WHERE SALARY > 50000;

-- 7. Retrieve all employees working in the IT department.
SELECT * FROM EMPLOYEES
WHERE DEPARTMENT = 'IT';

-- 8. Display employees who belong to Delhi.
SELECT * FROM EMPLOYEES
WHERE CITY = 'DELHI';

-- 9. Find employees whose salary is less than 45,000.
SELECT * FROM EMPLOYEES
WHERE SALARY < 45000;

-- 10. Display all employees who do not work in the HR department.
SELECT * FROM EMPLOYEES
WHERE DEPARTMENT = 'HR';

-- 11. Write an SQL query to TRUNCATE the employees table.
TRUNCATE EMPLOYEES;

-- 12. Write a query to DROP the employees table.
DROP TABLE EMPLOYEES;

-- 13. Write a Query to Drop the Database
DROP DATABASE DAY1;