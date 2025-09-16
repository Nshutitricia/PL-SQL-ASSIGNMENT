
-- Create Departments table (Parent table)
CREATE TABLE Departments (
    DepartmentID NUMBER PRIMARY KEY,
    DepartmentName VARCHAR2(100) NOT NULL UNIQUE,
    Location VARCHAR2(100),
    Budget NUMBER(15,2) CHECK (Budget >= 0)
);

-- Create Employees table (Child table)
CREATE TABLE Employees (
    EmployeeID NUMBER PRIMARY KEY,
    FirstName VARCHAR2(50) NOT NULL,
    LastName VARCHAR2(50) NOT NULL,
    Email VARCHAR2(100) UNIQUE NOT NULL,
    Phone VARCHAR2(20),
    HireDate DATE NOT NULL,
    Salary NUMBER(10,2) CHECK (Salary >= 0),
    DepartmentID NUMBER,
    ManagerID NUMBER,
    CONSTRAINT fk_emp_dept FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID) ON DELETE CASCADE,
    CONSTRAINT fk_emp_manager FOREIGN KEY (ManagerID) REFERENCES Employees(EmployeeID),
    CONSTRAINT chk_salary_range CHECK (Salary BETWEEN 20000 AND 200000),
    CONSTRAINT chk_hire_date CHECK (HireDate >= TO_DATE('2000-01-01', 'YYYY-MM-DD'))
);

-- Insert sample data
INSERT INTO Departments VALUES (1, 'Human Resources', 'Building A', 500000.00);
INSERT INTO Departments VALUES (2, 'Information Technology', 'Building B', 1000000.00);
INSERT INTO Departments VALUES (3, 'Finance', 'Building A', 750000.00);
INSERT INTO Departments VALUES (4, 'Marketing', 'Building C', 600000.00);

INSERT INTO Employees VALUES (101, 'John', 'Doe', 'john.doe@company.com', '123-456-7890', TO_DATE('2020-01-15', 'YYYY-MM-DD'), 75000.00, 2, NULL);
INSERT INTO Employees VALUES (102, 'Jane', 'Smith', 'jane.smith@company.com', '987-654-3210', TO_DATE('2019-03-20', 'YYYY-MM-DD'), 85000.00, 2, 101);
INSERT INTO Employees VALUES (103, 'Bob', 'Johnson', 'bob.johnson@company.com', '456-789-0123', TO_DATE('2021-06-10', 'YYYY-MM-DD'), 65000.00, 1, NULL);
INSERT INTO Employees VALUES (104, 'Alice', 'Brown', 'alice.brown@company.com', '789-012-3456', TO_DATE('2020-11-05', 'YYYY-MM-DD'), 70000.00, 3, NULL);
INSERT INTO Employees VALUES (105, 'Charlie', 'Wilson', 'charlie.wilson@company.com', '321-654-9870', TO_DATE('2022-02-28', 'YYYY-MM-DD'), 60000.00, 4, NULL);