-- =========================================
-- CREATE DATABASE
-- =========================================

CREATE DATABASE CompanyDB;
USE CompanyDB;

-- =========================================
-- EMPLOYEES TABLE
-- =========================================

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50),
    Salary DECIMAL(10,2),
    DepartmentID INT,
    HireDate DATE,
    ManagerID INT
);

INSERT INTO Employees VALUES
(1, 'John', 50000, 1, '2020-01-15', NULL),
(2, 'Smith', 60000, 2, '2019-03-10', 1),
(3, 'David', 45000, 1, '2021-07-20', 1),
(4, 'Raj', 70000, 3, '2018-09-25', 2),
(5, 'Amit', 55000, 2, '2022-02-11', 2),
(6, 'Neha', 40000, NULL, '2023-01-01', 1),
(7, 'Karan', 75000, 3, '2017-05-18', 4),
(8, 'Pooja', 65000, 2, '2021-12-01', 2);

-- =========================================
-- DEPARTMENTS TABLE
-- =========================================

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50),
    Location VARCHAR(50)
);

INSERT INTO Departments VALUES
(1, 'HR', 'Delhi'),
(2, 'IT', 'Mumbai'),
(3, 'Finance', 'Delhi'),
(4, 'Sales', 'Pune');

-- =========================================
-- CUSTOMERS TABLE
-- =========================================

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50)
);

INSERT INTO Customers VALUES
(1, 'Rahul'),
(2, 'Ankit'),
(3, 'Sneha'),
(4, 'Riya');

-- =========================================
-- ORDERS TABLE
-- =========================================

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

INSERT INTO Orders VALUES
(101, 1, 1500),
(102, 1, 2500),
(103, 2, 3000),
(104, 3, 1200);

-- =========================================
-- PRODUCTS TABLE
-- =========================================

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Price DECIMAL(10,2),
    Category VARCHAR(50)
);

INSERT INTO Products VALUES
(1, 'Laptop', 60000, 'Electronics'),
(2, 'Mouse', 500, 'Electronics'),
(3, 'Keyboard', 1500, 'Electronics'),
(4, 'Chair', 3500, 'Furniture'),
(5, 'Table', 7000, 'Furniture');

-- =========================================
-- STUDENTS TABLE
-- =========================================

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50),
    Marks INT,
    SubjectName VARCHAR(50)
);

INSERT INTO Students VALUES
(1, 'Rohit', 85, 'Math'),
(2, 'Aman', 70, 'Math'),
(3, 'Priya', 90, 'Science'),
(4, 'Kajal', 65, 'Science'),
(5, 'Vikas', 88, 'English');

-- =========================================
-- SUBQUERY QUESTIONS ANSWERS
-- =========================================

-- 1. Employees whose salary is greater than average salary

SELECT *
FROM Employees
WHERE Salary > (
    SELECT AVG(Salary)
    FROM Employees
);

-- 2. Employees working in same department as John

SELECT *
FROM Employees
WHERE DepartmentID = (
    SELECT DepartmentID
    FROM Employees
    WHERE EmployeeName = 'John'
);

-- 3. Second highest salary

SELECT MAX(Salary) AS SecondHighestSalary
FROM Employees
WHERE Salary < (
    SELECT MAX(Salary)
    FROM Employees
);

-- 4. Employees earning maximum salary in each department

SELECT *
FROM Employees E1
WHERE Salary = (
    SELECT MAX(Salary)
    FROM Employees E2
    WHERE E1.DepartmentID = E2.DepartmentID
);

-- 5. Departments having more than 5 employees

SELECT *
FROM Departments
WHERE DepartmentID IN (
    SELECT DepartmentID
    FROM Employees
    GROUP BY DepartmentID
    HAVING COUNT(*) > 5
);

-- 6. Employees not assigned to any department

SELECT *
FROM Employees
WHERE DepartmentID IS NULL;

-- 7. Customers who never placed any orders

SELECT *
FROM Customers
WHERE CustomerID NOT IN (
    SELECT CustomerID
    FROM Orders
);

-- 8. Products whose price is higher than average price

SELECT *
FROM Products
WHERE Price > (
    SELECT AVG(Price)
    FROM Products
);

-- 9. Employees hired after Smith

SELECT *
FROM Employees
WHERE HireDate > (
    SELECT HireDate
    FROM Employees
    WHERE EmployeeName = 'Smith'
);

-- 10. Students scoring higher than average marks

SELECT *
FROM Students
WHERE Marks > (
    SELECT AVG(Marks)
    FROM Students
);