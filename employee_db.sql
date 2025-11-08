--Creating tables for the Employee Management System
-- also implementing constraints on the table

-- Employee Table
CREATE TABLE Employee (
    Emp_id INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Phone VARCHAR(20) UNIQUE,
    Email VARCHAR(100) UNIQUE,
    Street VARCHAR(100),
    City VARCHAR(50),
    DOB DATE CHECK (DOB <= CURRENT_DATE),
    Manager_id INT,
    FOREIGN KEY (Manager_id) REFERENCES Employee(Emp_id)
);

-- Department Table
CREATE TABLE Department (
    Dept_id INT PRIMARY KEY,
    Manager_id INT,
    Name VARCHAR(100) NOT NULL UNIQUE,
    Building VARCHAR(100) NOT NULL,
    Floor INT CHECK (Floor >= 0),
    FOREIGN KEY (Manager_id) REFERENCES Employee(Emp_id)
);

-- Project Table
CREATE TABLE Project (
    Proj_id INT PRIMARY KEY,
    Emp_id INT NOT NULL,
    Dept_id INT NOT NULL,
    Name VARCHAR(100) NOT NULL,
    Budget DECIMAL(15, 2) DEFAULT 0 CHECK (Budget >= 0),
    Start_date DATE NOT NULL,
    End_date DATE NOT NULL,
    FOREIGN KEY (Emp_id) REFERENCES Employee(Emp_id),
    FOREIGN KEY (Dept_id) REFERENCES Department(Dept_id),
    CHECK (End_date >= Start_date)
);

-- Attendance Table
CREATE TABLE Attendance (
    Attend_id INT PRIMARY KEY,
    Emp_id INT NOT NULL,
    Date DATE NOT NULL,
    Status VARCHAR(20) CHECK (Status IN ('Present', 'Absent', 'Leave')),
    FOREIGN KEY (Emp_id) REFERENCES Employee(Emp_id),
    UNIQUE (Emp_id, Date)  -- Ensures one entry per day per employee
);

-- Salary Table
CREATE TABLE Salary (
    Salary_id INT PRIMARY KEY,
    Emp_id INT NOT NULL,
    Date DATE NOT NULL,
    Base_salary DECIMAL(15, 2) DEFAULT 0 CHECK (Base_salary >= 0),
    Bonus DECIMAL(15, 2) DEFAULT 0 CHECK (Bonus >= 0),
    Deduction DECIMAL(15, 2) DEFAULT 0 CHECK (Deduction >= 0),
    Net_pay DECIMAL(15, 2) CHECK (Net_pay >= 0),
    FOREIGN KEY (Emp_id) REFERENCES Employee(Emp_id),
    UNIQUE (Emp_id, Date)  -- Only one salary record per month per employee
);


--CRUD Operations

--1. Create (Insert)
INSERT INTO Employee (Emp_id, Name, Phone, Email, Street, City, DOB, Manager_id) VALUES
(1, 'Nobita Nobi', '9841235632', 'nobita@gmail.com', 'Baneshwor', 'Kathmandu', '1999-05-10', NULL),
(2, 'Shizuka Minamoto', '9841395870', 'shizuka@gmail.com', 'Putalisadak', 'Kathmandu', '1998-03-15', 1),
(3, 'Yumeko Kawai', '9812329043', 'yumeko@gmail.com', 'Tripureshwor', 'Kathmandu', '1999-11-01', 2),
(4, 'Suneo Honekaw', '9809324589', 'suneo@gmail.com', 'New Road', 'Kathmandu', '2002-01-21', NULL),
(5, 'Nobisuke Nobi', '9821346576', 'nobisuke@gmail.com', 'Boudha', 'Kathmandu', '2000-07-08', NULL),
(6, 'Tamako Nobi', '9847098765', 'tamako@gmail.com', 'Koteshwor', 'Kathmandu', '2000-05-26', NULL),
(7, 'Crayon Shinchan', '9842346576', 'shinchan@gmail.com', 'Naxal', 'Kathmandu', '2001-04-22', NULL),
(8, 'Rachel Green', '9841237632', 'rachel@gmail.com', 'Baluwatar', 'Kathmandu', '2002-07-16', NULL),
(9, 'Joey Tribbiani', '9851172336', 'joey@gmail.com', 'Maitidevi', 'Kathmandu', '2001-03-14', NULL),
(10, 'Ross Geller', '9823852557', 'ross@gmail.com', 'Sinamangal', 'Kathmandu', '1998-08-12', NULL),
(11, 'Monica Geller', '9848795432', 'monica@gmail.com', 'Balaju', 'Kathmandu', '1997-02-09', NULL),
(12, 'Hidetoshi Dekisugi', '98133235612', 'dekisugi@gmail.com', 'kalimati', 'Kathmandu', '1998-08-20', 3);

INSERT INTO Department (Dept_id, Manager_id, Name, Building, Floor) VALUES
(101, 1, 'Human Resources', 'A Block', 2),
(102, 2, 'Engineering', 'B Block', 3),
(103, 3, 'Marketing', 'C Block', 1);

INSERT INTO Project (Proj_id, Emp_id, Dept_id, Name, Budget, Start_date, End_date) VALUES
(201, 2, 102, 'Website Redesign', 50000, '2025-01-01', '2025-05-30'),
(202, 3, 103, 'Social Media Campaign', 30000, '2025-05-15', '2025-08-15'),
(203, 4, 102, 'Mobile App Development', 80000, '2025-03-01', '2025-07-30');

INSERT INTO Attendance (Attend_id, Emp_id, Date, Status) VALUES
(301, 1, '2025-07-25', 'Present'),
(302, 2, '2025-07-25', 'Present'),
(303, 3, '2025-07-25', 'Absent'),
(304, 4, '2025-07-25', 'Absent'),
(305, 5, '2025-07-25', 'Present'),
(306, 6, '2025-07-25', 'Present'),
(307, 7, '2025-07-25', 'Present'),
(308, 8, '2025-07-25', 'Absent'),
(309, 9, '2025-07-25', 'Present'),
(310, 10, '2025-07-25', 'Absent'),
(311, 11, '2025-07-25', 'Present'),
(312, 12, '2025-07-25', 'Present');

INSERT INTO Salary (Salary_id, Emp_id, Date, Base_salary, Bonus, Deduction, Net_pay) VALUES
(401, 1, '2025-07-01', 70000, 5000, 2000, 73000),
(402, 2, '2025-07-01', 65000, 4000, 1500, 67500),
(403, 3, '2025-07-01', 60000, 3000, 1000, 62000),
(404, 4, '2025-07-01', 58000, 2500, 1000, 59500),
(405, 5, '2025-07-01', 55000, 2000, 800, 56200),
(406, 6, '2025-07-01', 53000, 1800, 700, 54100),
(407, 7, '2025-07-01', 50000, 1500, 600, 50900),
(408, 8, '2025-07-01', 48000, 1200, 500, 48700),
(409, 9, '2025-07-01', 47000, 1000, 400, 47600),
(410, 10, '2025-07-01', 46000, 800, 300, 46500),
(411, 11, '2025-07-01', 45000, 700, 300, 45400),
(412, 12, '2025-07-01', 44000, 500, 200, 44300);

-- 2. Read
SELECT * FROM Project;
SELECT Name, Budget 
FROM Project WHERE Budget > 50000; -- Budget over 50k

SELECT * FROM Department;
SELECT Name FROM Department WHERE Floor = '1';

SELECT * FROM Employee;
SELECT * FROM Employee WHERE Emp_id = 1;
SELECT * FROM Employee -- finding employee whose name starts with 'R'
WHERE Name LIKE 'R%';

SELECT * FROM Attendance
WHERE Status = 'Present';

SELECT * FROM Attendance
WHERE Date = '2025-07-25';

-- 3. Update 

UPDATE Employee
SET Phone = '9801234567'
WHERE Emp_id = 1;
SELECT * FROM Employee;

UPDATE Department 
SET Floor = '3' WHERE Name = 'Engineering';
SELECT * FROM Department;

UPDATE Project --increasing budget
SET Budget = Budget + 10000 WHERE Dept_id = 102;
SELECT * FROM Project;

UPDATE Attendance
SET Status = 'Present'
WHERE Attend_id = 303;
SELECT * from Attendance;

-- 4. Delete
DELETE FROM Project
WHERE Budget > 160000;
SELECT * from Project;

DELETE FROM Department
WHERE floor = 5;
SELECT * from Department;

-- Commit
BEGIN;

INSERT INTO Employee (Emp_id, Name, Phone, Email, Street, City, DOB, Manager_id)
Values (13, 'Chandler Bing', '98133235121', 'chandler@gmail.com', 'kuleshwor', 'Kathmandu', '1997-11-13', NULL);

COMMIT;
SELECT * FROM Employee;

-- Rollback
BEGIN;

INSERT INTO Employee (Emp_id, Name, Phone, Email, Street, City, DOB, Manager_id)
VALUES (14, 'ABC', '9841614513', 'abc@mail.com', 'Newroad', 'Kathmandu', '1995-01-01', 1);

ROLLBACK;
SELECT * FROM Employee;

-- Rollback to Savepoint

BEGIN;

INSERT INTO Employee (Emp_id, Name, Phone, Email, Street, City, DOB, Manager_id)
VALUES (14, 'Cat Valentine', '9801234532', 'cat@gmail.com', 'Bagbazar', 'Kathmandu', '2002-01-03', NULL);

SAVEPOINT after_employee;

-- Department (with an error)
INSERT INTO Department (Dept_id, Manager_id, Name, Building, Floor)
VALUES (104, 14, 'Fake Dept', 'Building X', 1);  -- Will fail due to CHECK constraint (Floor >= 0)

ROLLBACK TO SAVEPOINT after_employee;

COMMIT;

SELECT * FROM Employee;
SELECT * FROM Department;

-- Inner Join
SELECT 
    e.Name AS Employee,
    d.Name AS Department,
    p.Name AS Project
FROM 
    Project p
INNER JOIN Employee e ON p.Emp_id = e.Emp_id
INNER JOIN Department d ON p.Dept_id = d.Dept_id;

-- Left Join with where condition on right join
SELECT 
    e.Name AS Employee,
    p.Name AS Project,
    p.Budget
FROM 
    Employee e
LEFT JOIN Project p ON e.Emp_id = p.Emp_id
WHERE 
    p.Budget > 30000;

-- Self Join on Table, for hierarchical data 
SELECT 
    e.Name AS Employee,
    m.Name AS Manager
FROM 
    Employee e
LEFT JOIN Employee m ON e.Manager_id = m.Emp_id;

-- pagination for every 20 record

-- Page 1: First 5 records
SELECT * FROM Employee
ORDER BY Emp_id
LIMIT 5 OFFSET 0;

-- Page 1: First 10 records
SELECT * FROM Employee
ORDER BY Emp_id
LIMIT 10 OFFSET 5;

-- Top 10 records
SELECT * FROM Salary
ORDER BY Net_pay DESC
LIMIT 10;

SELECT * FROM Salary
ORDER BY Net_pay ASC
LIMIT 10;

--Max annual salary of staff
SELECT MAX(Base_salary * 12) AS Max_Annual_Salary FROM Salary;

--or

--SELECT *, (Base_salary * 12) AS Annual_Salary
--FROM Salary
--WHERE (Base_salary * 12) = (
--    SELECT MAX(Base_salary * 12) FROM Salary
--);

