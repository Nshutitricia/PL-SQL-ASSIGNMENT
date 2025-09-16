CREATE VIEW EmployeeDetailsView AS
SELECT 
    e.EmployeeID,
    e.FirstName || ' ' || e.LastName AS FullName,
    e.Email,
    e.Phone,
    e.HireDate,
    e.Salary,
    d.DepartmentName,
    d.Location AS DepartmentLocation,
    mgr.FirstName || ' ' || mgr.LastName AS ManagerName,
    TRUNC(MONTHS_BETWEEN(SYSDATE, e.HireDate)/12) AS YearsOfService,
    CASE 
        WHEN e.Salary < 60000 THEN 'Entry Level'
        WHEN e.Salary BETWEEN 60000 AND 80000 THEN 'Mid Level'
        ELSE 'Senior Level'
    END AS SalaryGrade
FROM Employees e
LEFT JOIN Departments d ON e.DepartmentID = d.DepartmentID
LEFT JOIN Employees mgr ON e.ManagerID = mgr.EmployeeID;

CREATE VIEW DepartmentSummaryView AS
SELECT 
    d.DepartmentID,
    d.DepartmentName,
    d.Location,
    d.Budget,
    COUNT(e.EmployeeID) AS TotalEmployees,
    AVG(e.Salary) AS AverageSalary,
    MIN(e.Salary) AS MinSalary,
    MAX(e.Salary) AS MaxSalary,
    SUM(e.Salary) AS TotalSalaryCost,
    (d.Budget - NVL(SUM(e.Salary),0)) AS RemainingBudget
FROM Departments d
LEFT JOIN Employees e ON d.DepartmentID = e.DepartmentID
GROUP BY d.DepartmentID, d.DepartmentName, d.Location, d.Budget;

CREATE VIEW HighPerformersView AS
SELECT 
    EmployeeID,
    FullName,
    DepartmentName,
    Salary,
    SalaryGrade,
    YearsOfService
FROM EmployeeDetailsView
WHERE Salary > (
    SELECT AVG(Salary) 
    FROM EmployeeDetailsView edv 
    WHERE edv.DepartmentName = EmployeeDetailsView.DepartmentName
);