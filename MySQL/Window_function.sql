-- Window function:
# 1.Aggregation -> sum, avg, min, max, count
# 2.Ranking -> row_number(), rank(), dense_rank(), ntile()
# 3.values -> lead, lag, first_value, last_value

CREATE DATABASE company;

-- Step 2: Use the database
USE company;

-- Step 3: Create the employee table
CREATE TABLE employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT
);

-- Step 4: Insert data into the employee table
INSERT INTO employee (emp_id, emp_name, department, salary) VALUES
(1, 'Amit', 'HR', 40000),
(2, 'Priya', 'HR', 45000),
(3, 'Rahul', 'IT', 50000),
(4, 'Sneha', 'IT', 60000),
(5, 'Rohan', 'IT', 55000),
(6, 'Neha', 'Sales', 30000),
(7, 'Vikas', 'Sales', 35000),
(8, 'Vishal', 'IT', 35000),
(9, 'Amar', 'Sales', 55000);

SELECT * FROM EMPLOYEE;

-- Aggregation function --

select * ,
sum(salary) over ( partition by department order by department) as sum_fun,
avg(salary) over ( partition by department order by department) as avg_fun,
min(salary) over ( partition by department order by department) as min_fun,
max(salary) over ( partition by department order by department) as max_fun,
count(salary) over ( partition by department order by department) as count_fun
from employee;

-- Ranking function --

select * from employee ;

select *,
row_number() over ( order by salary ) as row_no,
row_number() over ( partition by department order by salary ) as row_no_par
from employee;

select *,
rank() over ( order by salary ) as rank_fun,
dense_rank() over ( order by salary ) as dense_rank_fun,
ntile(4) over ( order by salary ) as ntile_fun
from employee;

-- Value function --

select * from employee;

select *,
lead(salary) over ( order by salary ) as lead_fun,
lag(salary) over ( order by salary ) as lag_fun,
first_value(salary) over ( order by salary ) as first_value_fun,
last_value(salary) over ( order by salary 
						range between unbounded preceding and unbounded following) 
						as last_value_fun
from employee;

