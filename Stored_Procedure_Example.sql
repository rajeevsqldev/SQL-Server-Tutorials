use company_db;

-- Write a stored procedure to fetch all employees from Employees table.
CREATE  PROCEDURE procGetAllEmployees
AS
BEGIN 
	SELECT * FROM Employees;
END

EXECUTE procGetAllEmployees;
 
-- Write a stored procedure to get employee details by Employee ID.
CREATE PROCEDURE peocGetEmployeesDetailsByEmployeeId(@employeeId INT)
AS  
BEGIN 
	SELECT * FROM Employees WHERE ID = @employeeId;
END
EXECUTE peocGetEmployeesDetailsByEmployeeId @employeeId = 1;
-- Write a stored procedure to get employees by Department name.
CREATE PROCEDURE procGetEmployeeByDepartment @DepartmentName VARCHAR (50)
AS 
BEGIN 
	SELECT * FROM Employees WHERE Department = @DepartmentName;
END
EXECUTE procGetEmployeeByDepartment @DepartmentName = Sales;
-- Write a stored procedure to insert a new employee record into Employees table.
CREATE PROCEDURE procInsertRecord1
    @ID INT,
    @Name VARCHAR(50),
    @Department VARCHAR(50),
    @Salary DECIMAL(10,2)
AS  
BEGIN 
    INSERT INTO Employees(ID, Name, Department, Salary)
    VALUES(@ID, @Name, @Department, @Salary);
END;
EXEC procInsertRecord1 11, 'Amit', 'IT', 55000.75;



-- Write a stored procedure to update employee salary based on Employee ID.
CREATE PROCEDURE procUpdateSalaryByEmployeeId1(@EmployeeId INT, @Salary DECIMAL(10,2))
AS
BEGIN
	UPDATE Employees SET Salary =@Salary  WHERE ID = @EmployeeId;
END
EXEC procUpdateSalaryByEmployeeId1 
    @EmployeeId = 1, 
    @Salary = 200009.00;


-- Write a stored procedure to delete an employee by Employee ID.
CREATE PROCEDURE PROC_DELETE_EMPLOYEE_BY_ID(@employeeId INT)
AS
BEGIN 
	DELETE FROM Employees WHERE ID = @employeeId;
END
EXECUTE PROC_DELETE_EMPLOYEE_BY_ID @employeeId = 11;

-- Write a stored procedure to find employees whose salary is greater than a given value (parameterized).
-- Write a stored procedure to return total number of employees in a table.
-- Write a stored procedure using OUTPUT parameter to return employee count.
-- Write a stored procedure to find highest salary in Employees table.
-- Write a stored procedure to get second highest salary.
-- Write a stored procedure to fetch top 5 highest paid employees.
-- Write a stored procedure to get employees using multiple parameters (Department, Salary range).
-- Write a stored procedure using TRY-CATCH for error handling.
-- Write a stored procedure to use dynamic SQL for selecting data.
-- Write a stored procedure to join Employees and Department tables.
-- Write a stored procedure to get department-wise employee count.
-- Write a stored procedure to get average salary of employees.
-- Write a stored procedure to prevent duplicate employee insertion.
-- Write a stored procedure to return employee list in ascending order of salary.