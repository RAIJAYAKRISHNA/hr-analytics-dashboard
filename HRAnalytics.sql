CREATE DATABASE HRAnalytics;
GO

USE HRAnalytics;
GO

-- Departments Table
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50)
);

--Employees Table
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50),
    DepartmentID INT,
    Gender VARCHAR(10),
    JoinDate DATE,
    Salary DECIMAL(10,2),
    FOREIGN KEY (DepartmentID)
    REFERENCES Departments(DepartmentID)
);

--Attendance Table
CREATE TABLE Attendance (
    AttendanceID INT PRIMARY KEY,
    EmployeeID INT,
    AttendanceDate DATE,
    Status VARCHAR(10),
    FOREIGN KEY (EmployeeID)
    REFERENCES Employees(EmployeeID)
);

--Inserting Data into Departments Table
INSERT INTO Departments VALUES
(1,'IT'),
(2,'HR'),
(3,'Finance'),
(4,'Marketing');


--Inserting Data into Employees Table
INSERT INTO Employees VALUES
(101,'Rahul',1,'Male','2023-01-10',60000),
(102,'Priya',2,'Female','2023-02-15',55000),
(103,'Arjun',1,'Male','2023-03-20',70000),
(104,'Sneha',3,'Female','2023-01-25',65000),
(105,'Kiran',4,'Male','2023-04-05',50000),
(106,'Anjali',2,'Female','2023-05-12',58000),
(107,'Ravi',1,'Male','2023-06-18',72000),
(108,'Meena',3,'Female','2023-07-22',62000),
(109,'Vikram',4,'Male','2023-08-01',52000),
(110,'Pooja',1,'Female','2023-09-10',68000);

--Inserting Data into Attendance Table
INSERT INTO Attendance VALUES
(1,101,'2025-01-01','Present'),
(2,102,'2025-01-01','Absent'),
(3,103,'2025-01-01','Present'),
(4,104,'2025-01-01','Present'),
(5,105,'2025-01-01','Absent'),
(6,106,'2025-01-01','Present'),
(7,107,'2025-01-01','Present'),
(8,108,'2025-01-01','Present'),
(9,109,'2025-01-01','Absent'),
(10,110,'2025-01-01','Present'),

(11,101,'2025-01-02','Present'),
(12,102,'2025-01-02','Present'),
(13,103,'2025-01-02','Absent'),
(14,104,'2025-01-02','Present'),
(15,105,'2025-01-02','Present'),
(16,106,'2025-01-02','Present'),
(17,107,'2025-01-02','Present'),
(18,108,'2025-01-02','Absent'),
(19,109,'2025-01-02','Present'),
(20,110,'2025-01-02','Present');


--Task 1: Total Employees
SELECT COUNT(*) AS TotalEmployees
FROM Employees;

--Task 2: Average Salary
SELECT AVG(Salary) AS AverageSalary
FROM dbo.Employees;

--Task 3: Department Wise Employees
SELECT 
    e.DepartmentID,
    d.DepartmentName,
    COUNT(*) AS EmployeeCount
FROM dbo.Departments d
JOIN dbo.Employees e
    ON d.DepartmentID = e.DepartmentID
GROUP BY e.DepartmentID,d.DepartmentName
ORDER BY e.DepartmentID;

--Task 4: Top 5 Highest Paid Employees
SELECT TOP 5
    EmployeeName,
    Salary
FROM dbo.Employees
ORDER BY Salary DESC

--Task 5: Gender Distribution
SELECT
    Gender,
    COUNT(*) AS EmployeesCount
FROM dbo.Employees
GROUP BY Gender;

--Task 6: Attendance %
SELECT
ROUND(
100.0 *
SUM(CASE WHEN Status='Present' THEN 1 ELSE 0 END)
/
COUNT(*)
,2) AS AttendancePercentage
FROM Attendance;