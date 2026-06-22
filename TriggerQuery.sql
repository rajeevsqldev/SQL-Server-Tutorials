SELECT * FROM Employee;
EXEC sp_help Employee;
SELECT * FROM Employee_Log;
SELECT * FROM Salary_Audit;
SELECT * FROM Customers;
SELECT * FROM Product;
SELECT * FROM Orders;
SELECT * FROM OrderDetails;
SELECT * FROM Department;
SELECT * FROM EmployeeDepartment;
GO;



GO;

-- Create a trigger to log employee records whenever a new employee is inserted into the Employee table.
CREATE  TRIGGER trg_LogNewEmployee
ON dbo.Employee
after insert
as
begin
insert into dbo.Employee_Log(EmpID, ActionType, ActionDate)
SELECT EmpID, 'INSERT', GETDATE() FROM inserted;
end;

INSERT INTO dbo.Employee (EmpID, EmpName, Department, Salary, Email, Age, JoiningDate, ModifiedDate)
VALUES (4, 'John Doe', 'IT', 60000, 'john@gmail.com' , 30, '2024-01-15', GETDATE());

-- Create a trigger to store old and new salary values whenever an employee's salary is updated.
CREATE TRIGGER trg_SalaryAudit
ON Employee
AFTER UPDATE
AS
BEGIN
    INSERT INTO Salary_Audit
    (
        EmpID,
        OldSalary,
        NewSalary,
        UpdatedDate
    )
    SELECT
        d.EmpID,
        d.Salary AS OldSalary,
        i.Salary AS NewSalary,
        GETDATE()
    FROM deleted d
    INNER JOIN inserted i
        ON d.EmpID = i.EmpID
    WHERE d.Salary <> i.Salary;
END;
GO

UPDATE Employee
SET Salary = 60000
WHERE EmpID = 1;


-- 3. Create a trigger to prevent deletion of records from the Employee table.

-- 4. Create a trigger that automatically updates the ModifiedDate column whenever a record is updated.

-- 5. Create a trigger to maintain an audit table for INSERT, UPDATE, and DELETE operations.

-- 6. Create a trigger to prevent employees from being inserted with a salary less than ₹10,000.

-- 7. Create a trigger to display a message whenever a new employee is added.

-- 8. Create a trigger to track deleted employee records in a backup table.

-- 9. Create a trigger to restrict updates on weekends.

-- 10. Create a trigger to prevent duplicate email addresses from being inserted.

-- 11. Create a trigger to update the total order amount in the Orders table when a new order detail is inserted.

-- 12. Create a trigger to maintain inventory stock after a product sale.

-- 13. Create a trigger to prevent negative stock quantities.

-- 14. Create a trigger to automatically generate log entries for all DML operations.

-- 15. Create a trigger that records the username and timestamp whenever a record is updated.

-- 16. Create a trigger to validate employee age before insertion.

-- 17. Create a trigger to prevent updates to the primary key column.

-- 18. Create a trigger to archive records before deletion.

-- 19. Create a trigger to send data to an audit table when salary changes occur.

-- 20. Create a trigger to restrict deletion of employees belonging to a specific department.

-- 21. What is the difference between AFTER Trigger and INSTEAD OF Trigger?

-- 22. What are the INSERTED and DELETED pseudo tables in SQL Server triggers?

-- 23. Can a trigger call a stored procedure? Explain with an example.

-- 24. How do you disable and enable a trigger?

-- 25. What are nested triggers and recursive triggers?
