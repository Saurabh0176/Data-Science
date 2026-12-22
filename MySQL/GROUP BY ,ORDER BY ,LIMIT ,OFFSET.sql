CREATE DATABASE DATA;

USE DATA;

CREATE TABLE Patients (
    PatientID INT PRIMARY KEY,
    PatientName VARCHAR(50),
    Age INT,
    Gender VARCHAR(10),
    Disease VARCHAR(50),
    Doctor VARCHAR(50),
    City VARCHAR(50),
    BillAmount DECIMAL(10,2)
);

INSERT INTO Patients VALUES
(1, 'Amit', 25, 'Male', 'Diabetes', 'Dr. Sharma', 'Pune', 12000),
(2, 'Priya', 32, 'Female', 'Fever', 'Dr. Patel', 'Mumbai', 3000),
(3, 'Rahul', 45, 'Male', 'Heart Disease', 'Dr. Sharma', 'Delhi', 45000),
(4, 'Sneha', 29, 'Female', 'Diabetes', 'Dr. Khan', 'Pune', 15000),
(5, 'Vikas', 50, 'Male', 'Cancer', 'Dr. Patel', 'Mumbai', 80000),
(6, 'Neha', 22, 'Female', 'Fever', 'Dr. Sharma', 'Delhi', 2500),
(7, 'Rohit', 35, 'Male', 'Asthma', 'Dr. Khan', 'Pune', 10000),
(8, 'Anjali', 40, 'Female', 'Cancer', 'Dr. Patel', 'Mumbai', 75000),
(9, 'Karan', 28, 'Male', 'Diabetes', 'Dr. Sharma', 'Delhi', 11000),
(10, 'Pooja', 38, 'Female', 'Heart Disease', 'Dr. Khan', 'Pune', 50000),
(11, 'Arjun', 31, 'Male', 'Fever', 'Dr. Patel', 'Mumbai', 3500),
(12, 'Meera', 27, 'Female', 'Asthma', 'Dr. Sharma', 'Delhi', 9000),
(13, 'Suresh', 55, 'Male', 'Cancer', 'Dr. Khan', 'Pune', 90000),
(14, 'Kavya', 24, 'Female', 'Diabetes', 'Dr. Patel', 'Mumbai', 13000),
(15, 'Manoj', 48, 'Male', 'Heart Disease', 'Dr. Sharma', 'Delhi', 48000),
(16, 'Riya', 30, 'Female', 'Fever', 'Dr. Khan', 'Pune', 2800),
(17, 'Deepak', 42, 'Male', 'Asthma', 'Dr. Patel', 'Mumbai', 9500),
(18, 'Nisha', 36, 'Female', 'Cancer', 'Dr. Sharma', 'Delhi', 85000),
(19, 'Ajay', 33, 'Male', 'Diabetes', 'Dr. Khan', 'Pune', 14000),
(20, 'Simran', 26, 'Female', 'Fever', 'Dr. Patel', 'Mumbai', 3200);


SELECT * FROM PATIENTS;
-- Count the number of patients for each disease.
SELECT Disease, COUNT(*) AS COUNT_PATIENTS
FROM PATIENTS
GROUP BY Disease;

-- Find the average bill amount for each disease.
SELECT Disease , AVG(BILLAMOUNT) AS AVERAGE
FROM PATIENTS
GROUP BY Disease;

-- Find the total bill amount collected by each doctor.
SELECT DOCTOR, AVG(BILLAMOUNT) AS AVERAGE
FROM PATIENTS
GROUP BY DOCTOR;

-- Count the number of patients treated by each doctor.
SELECT DOCTOR, COUNT(*)
FROM PATIENTS
GROUP BY DOCTOR;

-- Find the maximum bill amount for each disease.
SELECT Disease , max(BILLAMOUNT)
FROM PATIENTS
GROUP BY Disease;

-- Find the minimum bill amount for each disease.
SELECT Disease , MIN(BILLAMOUNT)
FROM PATIENTS
GROUP BY Disease;
-- Show the average age of patients grouped by gender.
SELECT GENDER, AVG(AGE)
FROM PATIENTS
GROUP BY GENDER;

-- Count the number of patients in each city.
SELECT CITY, COUNT(PATIENTNAME) AS PATIENTS
FROM PATIENTS
GROUP BY CITY;

-- Find the total bill amount generated from each city.
SELECT CITY, SUM(BILLAMOUNT) AS AMOUNT
FROM PATIENTS
GROUP BY CITY;

-- Display diseases having more than 3 patients using GROUP BY and HAVING.
SELECT Disease, COUNT(PATIENTNAME)
FROM PATIENTS
GROUP BY Disease
HAVING count(PATIENTNAME) > 3;

-- Display the top 5 patients with the highest bill amounts.
SELECT * FROM PATIENTS
ORDER BY BILLAMOUNT DESC
LIMIT 5;

-- Display the first 3 patient records.
SELECT * FROM PATIENTS
LIMIT 3;

-- Show the top 7 youngest patients.
SELECT * FROM PATIENTS
ORDER BY AGE 
LIMIT 7;

-- Display 5 patient records after skipping the first 5 records.
SELECT * FROM PATIENTS
LIMIT 5
OFFSET 5;

-- Display all patients whose age is between 25 and 40.
SELECT * FROM PATIENTS
WHERE AGE > 25 AND AGE < 40;

-- Display all patients whose bill amount is between 10,000 and 50,000.
SELECT * FROM PATIENTS
WHERE BILLAMOUNT > 10000 AND BILLAMOUNT < 50000;

-- Show all patients whose names start with the letter 'A'.
SELECT * FROM PATIENTS
WHERE PATIENTNAME LIKE 'A%';

-- Display patients whose names end with the letter 'a'.
SELECT * FROM PATIENTS
WHERE PATIENTNAME LIKE '%A';

-- Show patients whose city is either Pune or Mumbai using the IN operator.
SELECT * FROM PATIENTS
WHERE CITY IN ('PUNE','MUMBAI');

-- Display patients who are suffering from Diabetes, Cancer, or Asthma using the IN operator.
SELECT * FROM PATIENTS
WHERE DISEASE IN ('DIABETES','CANCER','ASTHMA');

-- Find all patients whose bill amount is greater than 20,000.
SELECT * FROM PATIENTS
WHERE BILLAMOUNT > 20000;

-- Display patients whose age is less than 30 years.
SELECT * FROM PATIENTS
WHERE AGE < 30;

-- Show all patients whose age is greater than 35 and bill amount is greater than 15,000.
SELECT * FROM PATIENTS
WHERE AGE > 35 AND BILLAMOUNT > 15000;

-- Find patients who are from Delhi and suffering from Fever.
SELECT * FROM PATIENTS
WHERE CITY = 'DELHI' AND DISEASE = 'FEVER';
 
-- Display patients who are suffering from Cancer or Heart Disease.
SELECT * FROM PATIENTS
WHERE DISEASE = 'CANCER' OR DISEASE = 'HEART DISEASE' ;

-- Show all patients sorted by bill amount in ascending order.
SELECT * FROM PATIENTS
ORDER BY BILLAMOUNT ASC;

-- Display all patients sorted by age in descending order.
SELECT * FROM PATIENTS
ORDER BY AGE DESC;