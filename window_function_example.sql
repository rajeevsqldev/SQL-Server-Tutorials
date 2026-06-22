use company_db;
SELECT * FROM Employees;

-- Write a query to find average salary of employees in each department.
SELECT ID, Name, Department, Salary,
AVG(Salary) OVER (PARTITION BY Department ORDER BY ID ASC) AS averageSalary FROM Employees;

--Write a query to get the first employee from each department.
SELECT *
FROM (
    SELECT *,
    ROW_NUMBER() OVER (PARTITION BY Department ORDER BY ID) AS rn
    FROM Employees
) t
WHERE rn = 1; 
-- Write a query to find top 3 highest paid employees in each department.
SELECT *
FROM (
    SELECT *,
    DENSE_RANK() OVER (PARTITION BY Department ORDER BY Salary DESC) AS rnk
    FROM Employees
) t
WHERE rnk <= 3;[] over [partition


-- Write a query to count number of employees in each department.
SELECT ID, Name, Department, Salary, 
COUNT(*) OVER( PARTITION BY Department) AS countByDepartment
FROM Employees;
-- Write a query to calculate running total of salary within each department.
SELECT ID, Name, Department, Salary,
SUM(Salary) OVER( PARTITION BY Department ORDER BY ID) AS running_total_salary 
FROM Employees;
-- Write a query to remove duplicate records using PARTITION BY.
-- Write a query to find second highest salary in each department.
-- Write a query to assign dense rank to employees based on salary within each department.
-- Write a query to divide employees into 4 salary groups within each department.
-- Write a query to find lowest salary in each department.
SELECT ID ,Name, Department, Salary,
MIN(Salary) OVER (PARTITION BY Department ORDER BY Salary) AS lowest_salary_each_department
FROM Employees;
-- Write a query to calculate percentage rank of employees within each department.
SELECT ID,Name, Department, Salary,
PERCENT_RANK() OVER(PARTITION BY Department ORDER BY Salary) AS PERCENT_RANK 
FROM Employees;
