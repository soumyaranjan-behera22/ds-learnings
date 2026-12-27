CREATE TABLE Departments (
    dept_id    INT PRIMARY KEY,
    dept_name  VARCHAR(50),
    location   VARCHAR(50)
);

CREATE TABLE Employees (
    emp_id     INT PRIMARY KEY,
    emp_name   VARCHAR(50),
    salary     INT,
    dept_id    INT,
    manager_id INT
);

CREATE TABLE Projects (
    project_id   INT PRIMARY KEY,
    project_name VARCHAR(50),
    emp_id       INT,
    budget       INT
);

INSERT INTO Departments (dept_id, dept_name, location) VALUES
(1, 'Sales',   'Bhubaneswar'),
(2, 'IT',      'Bhubaneswar'),
(3, 'HR',      'Cuttack'),
(4, 'Finance', 'Puri');

INSERT INTO Employees (emp_id, emp_name, salary, dept_id, manager_id) VALUES
(101, 'Rahul',  60000, 2,    NULL),
(102, 'Sneha',  45000, 2,    101),
(103, 'Vikram', 40000, 1,    101),
(104, 'Anjali', 35000, 1,    103),
(105, 'Deepak', 50000, NULL, 101),
(106, 'Pooja',  48000, 2,    102),
(107, 'Manoj',  38000, 3,    101);

INSERT INTO Projects (project_id, project_name, emp_id, budget) VALUES
(1, 'Website',    102,  200000),
(2, 'Payroll',    106,  150000),
(3, 'CRM',        103,  300000),
(4, 'Audit',      NULL, 100000),
(5, 'Mobile App', 102,  250000);

SELECT * FROM Employees;
SELECT * FROM Projects;
SELECT * FROM Departments;

select emp_name,dept_name
