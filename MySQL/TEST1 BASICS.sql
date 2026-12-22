-- Create the Database
CREATE DATABASE Test1;

-- Use created Database
USE Test1;

-- Create table inside database
CREATE TABLE Employee(
Sr_no int primary key,
Emp_name varchar(20) not null,
City varchar(10),
Salary float,
Experience int not null
);

-- Fetch the table
SELECT * FROM employee;

-- Add record
INSERT INTO employee VALUES
(1,'ATHARVA','SATARA',50000,2),
(2,'RAM','PUNE',45000,2),
(3,'HARSH','PUNE',48000,2),
(4,'SUJAL','WAI',50000,1) ;

SELECT * FROM employee;

SELECT Emp_name,City,Experience FROM employee;

-- Remove data
-- Truncate(Remove data keeps table as it is) vs Drop(Remove data and table )

TRUNCATE employee;  -- remove only data and keeps the table structure as it is

DROP TABLE employee;  -- removes the data as well as table from tha database

DROP DATABASE test1;    -- Deletes the database from repo

