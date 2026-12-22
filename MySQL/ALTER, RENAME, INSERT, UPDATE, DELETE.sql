CREATE DATABASE StudentDB;

USE StudentDB;

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Age INT,
    Gender VARCHAR(10),
    Course VARCHAR(50),
    City VARCHAR(50)
);

INSERT INTO Students VALUES
(1,'Aarav','Sharma',20,'Male','BCA','Pune'),
(2,'Ananya','Patil',21,'Female','BBA','Mumbai'),
(3,'Rohan','Singh',22,'Male','BCA','Delhi'),
(4,'Priya','Gupta',20,'Female','BCom','Pune'),
(5,'Karan','Mehta',23,'Male','MBA','Ahmedabad'),
(6,'Sneha','Joshi',21,'Female','BCA','Nagpur'),
(7,'Rahul','Yadav',22,'Male','BBA','Lucknow'),
(8,'Pooja','Patel',20,'Female','BCom','Surat'),
(9,'Vikas','Verma',24,'Male','MBA','Jaipur'),
(10,'Neha','Reddy',21,'Female','BCA','Hyderabad'),
(11,'Arjun','Kumar',20,'Male','BCA','Pune'),
(12,'Isha','Nair',22,'Female','MBA','Kochi'),
(13,'Manish','Jain',21,'Male','BBA','Indore'),
(14,'Kavya','Rao',20,'Female','BCA','Bengaluru'),
(15,'Amit','Shah',23,'Male','MBA','Mumbai'),
(16,'Riya','Kapoor',19,'Female','BCom','Delhi'),
(17,'Siddharth','Mishra',22,'Male','BCA','Kanpur'),
(18,'Meera','Das',21,'Female','BBA','Kolkata'),
(19,'Nikhil','Chopra',24,'Male','MBA','Chandigarh'),
(20,'Divya','Saxena',20,'Female','BCA','Pune'),
(21,'Aditya','Roy',21,'Male','BCom','Kolkata'),
(22,'Simran','Kaur',22,'Female','MBA','Amritsar'),
(23,'Yash','Pandey',20,'Male','BCA','Varanasi'),
(24,'Tanvi','Kulkarni',21,'Female','BBA','Pune'),
(25,'Harsh','Malhotra',23,'Male','MBA','Delhi'),
(26,'Naina','Bansal',20,'Female','BCA','Jaipur'),
(27,'Deepak','Tiwari',22,'Male','BCom','Lucknow'),
(28,'Shreya','Mohan',21,'Female','BBA','Chennai'),
(29,'Abhishek','Soni',24,'Male','MBA','Bhopal'),
(30,'Aditi','Deshmukh',20,'Female','BCA','Pune'),
(31,'Rakesh','Pillai',21,'Male','BCA','Kochi'),
(32,'Mansi','Agarwal',22,'Female','MBA','Noida'),
(33,'Varun','Bhatia',20,'Male','BBA','Delhi'),
(34,'Nidhi','Garg',21,'Female','BCom','Gurgaon'),
(35,'Akash','Dubey',23,'Male','MBA','Kanpur'),
(36,'Payal','Singh',20,'Female','BCA','Patna'),
(37,'Mohit','Arora',21,'Male','BBA','Ludhiana'),
(38,'Sakshi','Jha',22,'Female','MBA','Ranchi'),
(39,'Rajat','Seth',20,'Male','BCom','Chandigarh'),
(40,'Komal','Bhatt',21,'Female','BCA','Dehradun'),
(41,'Ankit','Rawat',22,'Male','BCA','Pune'),
(42,'Preeti','Mishra',20,'Female','BBA','Allahabad'),
(43,'Gaurav','Khanna',23,'Male','MBA','Delhi'),
(44,'Sonal','Yadav',21,'Female','BCom','Lucknow'),
(45,'Nitin','Ahuja',20,'Male','BCA','Jaipur'),
(46,'Ruchi','Sinha',22,'Female','MBA','Patna'),
(47,'Pranav','Joshi',21,'Male','BBA','Nagpur'),
(48,'Swati','Menon',20,'Female','BCA','Bengaluru'),
(49,'Hemant','Gupta',24,'Male','MBA','Indore'),
(50,'Tanya','Kapoor',21,'Female','BCom','Mumbai');

SELECT * FROM STUDENTS;

-- ADD NEW COLUMN AND VALUES WILL BE NULL
ALTER TABLE STUDENTS 
ADD COLUMN MARKS INT;

-- ADD NEW COLUNM WITH DEFAULT VALUE
ALTER TABLE STUDENTS
ADD COLUMN MARK INT DEFAULT 0;

-- REMOVE THE COLUMN
ALTER TABLE STUDENTS
DROP COLUMN MARKS;

-- RENAME COLUMN
ALTER TABLE STUDENTS
RENAME COLUMN STUDENTID TO ROLL_NO;

-- RENAME TABLE NAME
ALTER TABLE STUDENTS
RENAME CHILD;

SELECT * FROM CHILD;

INSERT INTO CHILD VALUES
(51,'RAVAN','DASHANAN',100,'MALE','B.TECH','PUNE',90);

-- UPDATE DATA
UPDATE CHILD 
SET MARK = 90
WHERE ROLL_NO = 1;

UPDATE CHILD
SET COURSE = 'B.TECH'
WHERE ROLL_NO = 2;

-- REMOVE DATA FROM CHILD
DELETE FROM CHILD
WHERE ROLL_NO = 51;

SELECT * FROM CHILD
WHERE COURSE = 'BBA';

DELETE FROM CHILD
WHERE COURSE = 'BBA';

SET SQL_SAFE_UPDATES = 0;





-- Insert a student with ID 51, name Ritesh Kumar, age 22, gender Male, course BCA, city Pune.
INSERT INTO CHILD VALUES 
(51,'RITESH','KUMAR',22,'MALE','BCA','PUNE',90);

-- Insert a student with ID 52, name Pallavi Sharma, age 20, gender Female, course BBA, city Delhi.
INSERT INTO CHILD VALUES
(52,'PALLAVI','SHARMA',20,'FEMALE','BBA','DELHI',95);

-- Insert three new student records in a single query.
INSERT INTO CHILD VALUES
(53,'ATHARVA','SONAWANE',22,'MALE','B.TECH','PUNE',90),
(54,'HARSH','KALYANKAR',21,'MALE','B.TECH','PUNE',85),
(55,'SUJAL','RAUT',20,'MALE','B.TECH','PUNE',80);

-- Insert a student whose course is MBA and city is Bengaluru.
INSERT INTO CHILD VALUES
(56,'SHUBHAM','PHALKE',22,'MALE','MBA','BENGALURU',89);

-- Insert a student with ID 57 and age 19.
INSERT INTO CHILD VALUES 
(57,'PIYUSH','GAIKWAD',19,'MALE','MBA','PUNE',75);




-- Update the city of the student with StudentID 10 to Pune.
UPDATE CHILD
SET CITY = 'PUNE'
WHERE ROLL_NO = 10;

-- Change the course of the student with StudentID 25 from MBA to MCA.
UPDATE CHILD
SET COURSE = 'MCA'
WHERE ROLL_NO = 25;

-- Increase the age of all students enrolled in BCA by 1 year.
UPDATE CHILD
SET AGE = AGE + 1
WHERE COURSE = 'BCA';

-- Update the city of all students from Delhi to New Delhi.
UPDATE CHILD
SET CITY = 'NEW DELHI'
WHERE CITY = 'DELHI';

-- Change the gender of the student with StudentID 40 to Female.
UPDATE CHILD
SET GENDER = 'FEMALE'
WHERE ROLL_NO = 40;




-- Delete the student whose StudentID is 50.
DELETE FROM CHILD
WHERE ROLL_NO = 50;

-- Delete all students whose city is Jaipur.
DELETE FROM CHILD
WHERE CITY = 'JAIPUR';

-- Delete all students whose age is greater than 23.
DELETE FROM CHILD
WHERE AGE > 23;

-- Delete all students enrolled in the BCom course.
DELETE FROM CHILD
WHERE COURSE = 'BCOM';

-- Delete all records from the Students table without deleting the table itself.
DELETE FROM CHILD;


SELECT * FROM CHILD;
