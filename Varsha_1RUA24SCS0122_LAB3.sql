SELECT 
    USER() AS `Current_User`,
    @@hostname AS `Host_Name`,
    VERSION() AS `MySQL_Version`,
    NOW() AS `Current_Date_Time`;
-- output
-- 3	4	22:20:41	SELECT 
-- USER() AS `Current_User`,
-- @@hostname AS `Host_Name`,
-- VERSION() AS `MySQL_Version`,
--  NOW() AS `Current_Date_Time`
-- LIMIT 0, 1000	1 row(s) returned	0.000 sec / 0.000 sec

    CREATE DATABASE TechSolutions;
    -- output
    -- 3	6	22:22:45	CREATE DATABASE TechSolutions	1 row(s) affected	0.032 sec
    
USE TechSolutions;
-- output
-- 3	7	22:23:01	USE TechSolutions	0 row(s) affected	0.000 sec

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Salary DECIMAL(10, 2),
    BirthDate DATE,
    HireDate DATE
);
-- output
-- 	8	22:23:08	CREATE TABLE Employees (
-- EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
-- FirstName VARCHAR(50),
-- LastName VARCHAR(50),
-- Salary DECIMAL(10, 2),
-- BirthDate DATE,
-- HireDate DATE)	0 row(s) affected	0.062 sec

INSERT INTO Employees (FirstName, LastName, Salary, BirthDate, HireDate) VALUES
('John', 'Doe', 55000.30, '1985-06-15', '2010-01-20'),
('Jane', 'Smith', 65000.50, '1990-08-22', '2012-07-10'),
('Alice', 'Johnson', 72000.10, '1982-11-30', '2015-05-25'),
('Bob', 'Brown', 48000.90, '1978-03-12', '2018-09-15');
-- output
-- 	9	22:23:08	INSERT INTO Employees (FirstName, LastName, Salary, BirthDate, HireDate) VALUES
--  ('John', 'Doe', 55000.30, '1985-06-15', '2010-01-20'),
-- ('Jane', 'Smith', 65000.50, '1990-08-22', '2012-07-10'),
-- ('Alice', 'Johnson', 72000.10, '1982-11-30', '2015-05-25'),
-- ('Bob', 'Brown', 48000.90, '1978-03-12', '2018-09-15')	4 row(s) affected
-- Records: 4  Duplicates: 0  Warnings: 0	0.016 sec

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    OrderDate DATE,
    TotalAmount DECIMAL(10, 2),
    EmployeeID INT,
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);
-- output
-- 	10	22:23:08	CREATE TABLE Orders (
-- OrderID INT PRIMARY KEY AUTO_INCREMENT,
-- OrderDate DATE,
-- TotalAmount DECIMAL(10, 2),
-- EmployeeID INT,
-- FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID))	0 row(s) affected	0.062 sec

INSERT INTO Orders (OrderDate, TotalAmount, EmployeeID) VALUES
('2024-07-15', 250.00, 1),
('2024-08-10', 175.50, 2),
('2024-09-01', 300.00, 3),
('2024-09-10', 450.75, 1),
('2024-08-25', 123.40, 4);
-- output
-- 	11	22:23:08	INSERT INTO Orders (OrderDate, TotalAmount, EmployeeID) VALUES
-- ('2024-07-15', 250.00, 1),
-- ('2024-08-10', 175.50, 2),
-- ('2024-09-01', 300.00, 3),
-- ('2024-09-10', 450.75, 1),
-- ('2024-08-25', 123.40, 4)	5 row(s) affected
-- Records: 5  Duplicates: 0  Warnings: 0	0.000 sec

SELECT * FROM Employees;
-- output
-- 	12	22:24:01	SELECT * FROM Employees
-- LIMIT 0, 1000	4 row(s) returned	0.000 sec / 0.000 sec

SELECT FirstName, LastName, Salary, ROUND(Salary) AS Rounded_Salary
FROM Employees;
-- output
-- 	14	22:24:46	SELECT FirstName, LastName, Salary, ROUND(Salary) AS Rounded_Salary
-- FROM Employees
-- LIMIT 0, 1000	4 row(s) returned	0.016 sec / 0.000 sec

SELECT FirstName, LastName, Salary, ABS(Salary) AS Absolute_Salary
FROM Employees;
-- output
-- 	15	22:24:52	SELECT FirstName, LastName, Salary, ABS(Salary) AS Absolute_Salary
-- FROM Employees
-- LIMIT 0, 1000	4 row(s) returned	0.015 sec / 0.000 sec

SELECT OrderID, TotalAmount, CEIL(TotalAmount) AS Ceiling_Amount
FROM Orders;
-- output
-- 	16	22:24:57	SELECT OrderID, TotalAmount, CEIL(TotalAmount) AS Ceiling_Amount
-- FROM Orders
-- LIMIT 0, 1000	5 row(s) returned	0.015 sec / 0.000 sec

SELECT COUNT(*) AS Total_Employees FROM Employees;
-- output
-- 	17	22:25:41	SELECT COUNT(*) AS Total_Employees FROM Employees
-- LIMIT 0, 1000	1 row(s) returned	0.031 sec / 0.000 sec

SELECT SUM(Salary) AS Total_Salary_Expense FROM Employees;
-- output
-- 	18	22:25:46	SELECT SUM(Salary) AS Total_Salary_Expense FROM Employees
-- LIMIT 0, 1000	1 row(s) returned	0.016 sec / 0.000 sec

SELECT AVG(TotalAmount) AS Avg_Order_Amount FROM Orders;
-- output
-- 	19	22:25:54	SELECT AVG(TotalAmount) AS Avg_Order_Amount FROM Orders
-- LIMIT 0, 1000	1 row(s) returned	0.000 sec / 0.000 sec

SELECT FirstName, UPPER(FirstName) AS Upper_Name, LOWER(FirstName) AS Lower_Name
FROM Employees;
-- output
-- 	21	22:26:46	SELECT FirstName, UPPER(FirstName) AS Upper_Name, LOWER(FirstName) AS Lower_Name
-- FROM Employees
-- LIMIT 0, 1000	4 row(s) returned	0.016 sec / 0.000 sec

SELECT CONCAT(FirstName, ' ', LastName) AS Full_Name FROM Employees;
-- output
-- 	22	22:26:46	SELECT CONCAT(FirstName, ' ', LastName) AS Full_Name FROM Employees
-- LIMIT 0, 1000	4 row(s) returned	0.000 sec / 0.000 sec 

SELECT FirstName, SUBSTRING(FirstName, 1, 3) AS First3Chars FROM Employees;
-- output
-- 	23	22:26:46	SELECT FirstName, SUBSTRING(FirstName, 1, 3) AS First3Chars FROM Employees
-- LIMIT 0, 1000	4 row(s) returned	0.000 sec / 0.000 sec

SELECT CAST('2024-12-31' AS DATE) AS Converted_Date; 
-- output
-- 	24	22:27:12	SELECT CAST('2024-12-31' AS DATE) AS Converted_Date
-- LIMIT 0, 1000	1 row(s) returned	0.016 sec / 0.000 sec

SELECT NOW() AS 'Current_Timestamp';
-- output
-- 	25	22:28:12	SELECT NOW() AS 'Current_Timestamp'
-- LIMIT 0, 1000	1 row(s) returned	0.000 sec / 0.000 sec

SELECT OrderID, OrderDate, YEAR(OrderDate) AS Order_Year FROM Orders;
-- output
-- 	26	22:28:12	SELECT OrderID, OrderDate, YEAR(OrderDate) AS Order_Year FROM Orders
-- LIMIT 0, 1000	5 row(s) returned	0.000 sec / 0.000 sec

SELECT OrderID, OrderDate, DATE_ADD(OrderDate, INTERVAL 3 MONTH) AS New_OrderDate FROM Orders;
-- output
-- 	27	22:28:12	SELECT OrderID, OrderDate, DATE_ADD(OrderDate, INTERVAL 3 MONTH) AS New_OrderDate FROM Orders
-- LIMIT 0, 1000	5 row(s) returned	0.000 sec / 0.000 sec

SELECT OrderID, OrderDate, DATEDIFF(NOW(), OrderDate) AS Days_Since_Order FROM Orders;
-- output
-- 	28	22:28:12	SELECT OrderID, OrderDate, DATEDIFF(NOW(), OrderDate) AS Days_Since_Order FROM Orders
-- LIMIT 0, 1000	5 row(s) returned	0.016 sec / 0.000 sec


