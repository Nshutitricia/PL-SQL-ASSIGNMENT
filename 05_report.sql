WITH SalaryStats AS (
    SELECT 
        DepartmentName,
        COUNT(*) as EmployeeCount,
        AVG(Salary) as AvgSalary,
        MIN(Salary) as MinSalary,
        MAX(Salary) as MaxSalary,
        SUM(Salary) as TotalSalary
    FROM EmployeeDetailsView
    GROUP BY DepartmentName
)
SELECT '*** EMPLOYEE MANAGEMENT SYSTEM REPORT ***' AS ReportHeader FROM DUAL
UNION ALL
SELECT '=================================================' FROM DUAL
UNION ALL
SELECT 'Report Generated: ' || TO_CHAR(SYSDATE, 'YYYY-MM-DD HH24:MI:SS') FROM DUAL
UNION ALL
SELECT '' FROM DUAL
UNION ALL
SELECT '1. DEPARTMENT SUMMARY:' FROM DUAL
UNION ALL
SELECT '=====================' FROM DUAL
UNION ALL
SELECT DepartmentName || ' | Employees: ' || EmployeeCount || ' | Avg Salary: $' || TO_CHAR(AvgSalary, 'FM9999990.00') || ' | Total Cost: $' || TO_CHAR(TotalSalary, 'FM9999990.00') FROM SalaryStats
UNION ALL
SELECT '' FROM DUAL
UNION ALL
SELECT '2. TOP PERFORMERS (Above Department Average):' FROM DUAL
UNION ALL
SELECT '==============================================' FROM DUAL
UNION ALL
SELECT FullName || ' (' || DepartmentName || ') | Salary: $' || TO_CHAR(Salary, 'FM9999990.00') || ' | Grade: ' || SalaryGrade || ' | Experience: ' || YearsOfService || ' years' FROM HighPerformersView;

-- Additional reporting queries using window functions
SELECT 'SALARY RANKING BY DEPARTMENT' AS ReportSection FROM DUAL
UNION ALL
SELECT '================================' FROM DUAL
UNION ALL
SELECT TO_CHAR(ROW_NUMBER() OVER (ORDER BY Salary DESC)) || '. ' || FullName || ' - ' || DepartmentName || ' | $' || TO_CHAR(Salary, 'FM9999990.00') || ' | Rank in Dept: ' || TO_CHAR(DENSE_RANK() OVER (PARTITION BY DepartmentName ORDER BY Salary DESC)) FROM EmployeeDetailsView;