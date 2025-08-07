-- 1). Create a Database
create database project;
use project;

-- 2). Create a Table
CREATE TABLE Employees(EmployeeID int auto_increment primary key, 
					   FirstName Varchar(30) not null,
                       LastName varchar(30) not null,
                       Email varchar(100) unique not null,
                       PhoneNumber varchar(10) unique,
                       HireDate date not null,
                       JobTitle varchar(50) not null,
                       Department Varchar(20) not null,
                       Salary decimal(10,2) check(Salary>=0),
                       Status Enum('Working','Old Employee') default 'Working');
                       

-- 3). Insert Records                       
INSERT INTO Employees (EmployeeID, FirstName, LastName,Email, PhoneNumber, HireDate, JobTitle, Department, Salary,Status)
VALUES				  (1000, 'Krishna', 'Reddy', 'krishnareddy@gmail.com', '9848032919','2024-08-12','Data Analyst', 'Data Science',60000.00,'Working'),
					  (1001, 'Anil', 'Yadav', 'anil.yadav@hotmail.com', '9490836608', '2020-03-15', 'HR Manager', 'HR', 48000.00, 'Working'),
                      (1002, 'Shiva', 'Sai', 'Shiva.sai@yahoo.com', '8978558978', '2022-07-10', 'Software Engineer', 'Software Development', 64000.00, 'Working'),
                      (1003, 'Priya', 'Warrier', 'priya.Warrier@sun.com', '9922771155', '2024-01-25', 'Marketing Lead', 'Marketing', 45000.00, 'Working'),
                      (1004, 'Arjun', 'Reddy', 'Arjun.reddy@moon.com', '9421496780', '2018-11-05', 'Accountant', 'Finance', 76000.00, 'Old Employee'),
                      (1005, 'Sneha', 'Rana', 'sneha.rana@cvt.com', '9687920512', '2021-05-18', 'UI/UX Designer', 'Software Development', 90000.00, 'Working'),
                      (1006, 'Amir', 'Khan', 'amir.khan@cognizant.com', '9490009490', '2023-08-14', 'Data Analyst', 'Data Science', 78000.00, 'Old Employee'),
                      (1007, 'Vamsi', 'Emmanuel', 'vamsi.emmanuel@innomatics.com', '9666955302', '2020-09-30', 'HR Executive', 'HR', 42000.00, 'Working'),
                      (1008, 'Manish', 'Pandey', 'manish.Pandey@bcci.com', '9536175312', '2023-02-10', 'Sales Executive', 'Sales', 68000.00, 'Working'),
                      (1009, 'Uday', 'kiran', 'uday.kiran@innomatics.com', '9312085469', '2021-12-01', 'Content Writer', 'Marketing', 49000.00, 'Working'),
                      (1010, 'Ramesh', 'Chowdary', 'ramesh.chowdary@outlook.com', '8978512345', '2019-04-22', 'Finance Manager', 'Finance', 95000.00, 'Old Employee');
-- 4). Perform SQL Operations:
-- 	TO DISPLAY ALL THE COLUMN NAMES FROM THE EMPLOYEES TABLE.
SELECT COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'project' AND TABLE_NAME = 'Employees';

-- 	TO DISPLAY ALL THE COLUMNS AND RECORDS FROM THE EMPLOYEES TABLE.
SELECT * FROM Employees;

SELECT * FROM Employees WHERE Salary > 50000;

SELECT * FROM Employees WHERE Department='HR';

SELECT * FROM Employees ORDER BY HireDate DESC;

SELECT * FROM Employees WHERE FirstName LIKE 'K%';

SELECT * FROM Employees WHERE HireDate BETWEEN '2022-01-01' AND '2025-12-01';

SELECT * FROM Employees WHERE Department IN ('Sales', 'Finance');

set sql_safe_updates=0;

ALTER TABLE Employees
MODIFY Status ENUM('Working', 'Old Employee', 'Inactive');

UPDATE Employees SET Status='Inactive' WHERE HireDate < '2022-01-01';

SELECT FirstName, LastName, Salary,
    CASE 
        WHEN Salary < 40000 THEN 'Low'
        WHEN Salary BETWEEN 40000 AND 70000 THEN 'Medium'
        ELSE 'High'
    END AS SalaryCategory
FROM Employees;

DELETE FROM Employees WHERE Status='Inactive';


-- 5). Alter Table
ALTER TABLE Employees ADD Bonus DECIMAL(10,2) DEFAULT 0;


-- 6). Create a Second Table

-- 6.1). Create a new table named Departments.
CREATE TABLE Departments (
    DepartmentID INT AUTO_INCREMENT PRIMARY KEY,
    DepartmentName VARCHAR(50) UNIQUE NOT NULL
);

INSERT INTO Departments (DepartmentName) 
VALUES
		('HR'),
		('Software Development'),
		('Marketing'),
		('Finance'),
		('Sales'),
		('Data Science'),
        ('Operations');

-- 6.2). Add a FOREIGN KEY constraint in the Employees table that references the Departments table.

ALTER TABLE Employees
ADD DepartmentID INT;

ALTER TABLE Employees
ADD CONSTRAINT Department_
FOREIGN KEY (DepartmentID)
REFERENCES Departments(DepartmentID);
