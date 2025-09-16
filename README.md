# Database Development with PL/SQL - Group Quiz Assignment

## Course Information

- **Course**: Database Development with PL/SQL (INSY 8311)
- **Instructor**: Eric Maniraguha
- **Email**: eric.maniraguha@auca.ac.rw
- **Semester**: September 2025

## Group Assignment Details

- **Assignment**: Class Quiz (Group Work - 3 Students per Group)
- **Submission Date**: 15/09/2025

## Group Members

| Student Name      | Student ID | Email                    |
| ----------------- | ---------- | ------------------------ |
| [Tricia Nshuti]   | [27253]    | [nshutricia@gmail.com]   |
| [Denyse Uwamwezi] | [27976]    | [uwamudenyse8@gmail.com] |
| [Divine Izabayo]  | [27813]    | [izabayod05@gmail.com]   |

---

## Assignment Tasks Overview

### Task 1: Create a Table with Appropriate Columns and Constraints

We designed and implemented two core tables, `Departments` and `Employees`, using best practices from the lecture notes. Each table includes:

- **Primary keys** for unique identification
- **Foreign keys** for referential integrity
- **Unique, not null, and check constraints** for data validation

See `01_create_tables.sql` for the full code.

**Screenshots:**
![Department Table Structure](screenshots/department-desc.png)
_Department table structure with all constraints clearly shown._

![Employee Table Structure](screenshots/employee-desc.png)
_Employee table structure with all constraints clearly shown._

![Department Data](screenshots/department-data.png)
_Sample data inserted into Departments table._

![Employee Data](screenshots/employee-data.png)
_Sample data inserted into Employees table._

**Explanation:**
The `Departments` table stores department information, while `Employees` references both departments and managers, enforcing business rules and data integrity. Constraints such as salary range and valid hire dates prevent invalid data entry, as emphasized in the course materials.

### Task 2: Perform Different Types of Joins

We demonstrated all required join types using the `Employees` and `Departments` tables, as covered in the lecture notes. Each join type is used to answer different business questions and to show mastery of relational data retrieval:

- **Inner Join:** Employees with their department information
- **Left Join:** All employees, including those without a department
- **Right Join:** All departments, including those without employees
- **Full Outer Join:** All employees and all departments, matching where possible
- **Self Join:** Employees and their managers (hierarchical relationship)

See `02_joins.sql` for the queries.

**Screenshots:**
![Inner Join](screenshots/inner-join.png)
_INNER JOIN: Employees with their department information._

![Left Join](screenshots/left-join.png)
_LEFT JOIN: All employees, including those without a department._

![Right Join](screenshots/right-join.png)
_RIGHT JOIN: All departments, including those without employees._

![Full Outer Join](screenshots/full-outer-join.png)
_FULL OUTER JOIN: All employees and all departments, matching where possible._

![Self Join](screenshots/self-join.png)
_SELF JOIN: Employees and their managers._

**Explanation:**
These joins allow us to answer real-world queries, such as finding all employees in a department, listing departments with or without employees, and showing reporting lines. This is a key skill in database querying and analytics.

### Task 3: Create an Index to Optimize Query Performance

We created indexes on frequently queried columns to speed up data retrieval, following best practices from the lecture notes. Indexes are essential for optimizing query performance, especially as data grows.

See `03_index.sql` for the code.

**Screenshot:**
![Index Creation](screenshots/index-employee.png)
_Screenshot showing the created indexes on the Employees table, including single and composite indexes._

**Explanation:**
Indexes were created on `DepartmentID`, `Salary`, and `HireDate` in the Employees table, as well as a composite index. This ensures that queries filtering or sorting by these columns are much faster, which is critical for real-world database applications and aligns with the optimization strategies discussed in the course.

### Task 4: Create a View to Simplify Data Access

We created views to simplify complex queries and provide business-friendly data representations, as discussed in the lecture notes. Views are essential for data abstraction, security, and easier reporting.

See `04_view.sql` for the code.

**Screenshots:**
![EmployeeDetailsView](screenshots/employee-view.png)
_EmployeeDetailsView: Combines employee, department, and manager info for easy access._

![DepartmentSummaryView](screenshots/department-view.png)
_DepartmentSummaryView: Aggregated department data for management reporting._

![HighPerformersView](screenshots/high-performers-view.png)
_HighPerformersView: Employees earning above department average, useful for HR analytics._

**Explanation:**
Views like these make it easier to access and analyze data, enforce security, and encapsulate business logic. They are especially useful for reporting, analytics, and providing tailored data to different users.

### Task 5: Generate a Simple Report

We generated a formatted report summarizing department and employee performance, using advanced SQL features like window functions and aggregation, as recommended in the lecture notes.

See `05_report.sql` for the code.

**Screenshot:**
![Report Output](screenshots/report.png)
_Formatted report output showing department summaries and top performers._

**Explanation:**
The report provides a clear overview of the organization’s structure and performance, demonstrating the power of SQL for business intelligence and decision-making. It highlights key metrics such as average salary, total salary cost, and top performers by department.

---

## Screenshots and Results

All screenshots referenced above are included in the `screenshots/` folder and are directly linked in each task section for clarity and completeness.

---

## Key SQL Concepts Demonstrated

- ✅ Normalization (1NF, 2NF, 3NF)
- ✅ Referential Integrity
- ✅ Data Validation Constraints
- ✅ Primary and Foreign Key Relationships
- ✅ **DDL**: CREATE TABLE, CREATE INDEX, CREATE VIEW
- ✅ **DML**: INSERT, SELECT with complex queries
- ✅ **DQL**: Advanced SELECT with joins and subqueries
- ✅ **Constraints**: PRIMARY KEY, FOREIGN KEY, CHECK, NOT NULL, UNIQUE

---

## Group Collaboration Process

### Division of Work

- **Divine Izabayo**: Tasks 1 & 2 (Table Creation and Joins)
- **Denyse Uwamwezi**: Tasks 3 & 4 (Indexes and Views)
- **Tricia Nshuti**: Task 5 & Documentation (Reports and README)

---

## References

- Course Lecture Notes: "Introduction to SQL Command Basics (Recap)"
- Oracle SQL Documentation
- Course Reference Materials on Normalization and RDBMS

---

## Conclusion

This assignment successfully demonstrates the practical application of database development concepts including table design, relationship management, query optimization, and advanced SQL features. The implementation follows industry best practices and academic principles taught in the Database Development with PL/SQL course.

---

**Submission Date**: 16/09/2025  
**Course**: INSY 8311 - Database Development with PL/SQL  
**Institution**: Adventist University of Central Africa
