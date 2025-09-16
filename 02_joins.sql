SELECT 
    e.EmployeeID,
    e.FirstName || ' ' || e.LastName AS FullName,
    e.Email,
    d.DepartmentName,
    e.Salary
FROM Employees e
INNER JOIN Departments d ON e.DepartmentID = d.DepartmentID;

SELECT 
    e.EmployeeID,
    e.FirstName || ' ' || e.LastName AS FullName,
    NVL(d.DepartmentName, 'No Department') AS Department,
    e.Salary
FROM Employees e
LEFT JOIN Departments d ON e.DepartmentID = d.DepartmentID;

SELECT 
    d.DepartmentName,
    d.Location,
    COUNT(e.EmployeeID) AS EmployeeCount,
    AVG(e.Salary) AS AverageSalary
FROM Departments d
LEFT JOIN Employees e ON d.DepartmentID = e.DepartmentID
GROUP BY d.DepartmentName, d.Location;

SELECT 
    NVL(e.FirstName || ' ' || e.LastName, 'No Employee') AS FullName,
    NVL(d.DepartmentName, 'No Department') AS Department,
    e.Salary,
    d.Budget
FROM Employees e
FULL OUTER JOIN Departments d ON e.DepartmentID = d.DepartmentID;

SELECT 
    emp.FirstName || ' ' || emp.LastName AS Employee,
    mgr.FirstName || ' ' || mgr.LastName AS Manager,
    emp.Salary AS EmployeeSalary
FROM Employees emp
LEFT JOIN Employees mgr ON emp.ManagerID = mgr.EmployeeID;