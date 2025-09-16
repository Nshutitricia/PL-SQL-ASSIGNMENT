CREATE INDEX idx_employee_department 
ON Employees(DepartmentID);

CREATE INDEX idx_employee_salary 
ON Employees(Salary DESC);

CREATE INDEX idx_employee_hire_date 
ON Employees(HireDate);

-- Composite index for complex queries
CREATE INDEX idx_dept_salary_composite 
ON Employees(DepartmentID, Salary DESC);

-- Test query performance improvement
-- Before index: This would scan the entire table
-- After index: Uses the index for faster retrieval
SELECT 
    e.FirstName,
    e.LastName,
    e.Salary,
    d.DepartmentName
FROM Employees e
INNER JOIN Departments d ON e.DepartmentID = d.DepartmentID
WHERE e.Salary > 70000
ORDER BY e.Salary DESC;