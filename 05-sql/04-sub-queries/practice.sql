show databases;
CREATE database subquery_labs;
use subquery_labs;
CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL UNIQUE
);

INSERT INTO Departments VALUES
(101, 'HR'),
(102, 'IT'),
(103, 'Finance'),
(104, 'Marketing'),
(105, 'Operations'),
(106, 'Research');
CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50) NOT NULL,
    salary DECIMAL(10,2) NOT NULL,
    age INT CHECK(age >= 18),
    hire_date DATE,
    dept_id INT,
    FOREIGN KEY (dept_id)
    REFERENCES Departments(dept_id)
);

INSERT INTO Employees VALUES
(1,'Soumya',55000,21,'2024-01-15',102),
(2,'Adi',40000,22,'2023-08-10',101),
(3,'Ritesh',65000,28,'2022-03-20',102),
(4,'Omega',75000,25,'2021-11-05',103),
(5,'Rahul',35000,23,'2024-02-18',104),
(6,'Aman',82000,30,'2020-06-12',103),
(7,'Neha',47000,26,'2023-05-01',105),
(8,'Priya',68000,29,'2021-09-15',102),
(9,'Karan',39000,24,'2024-04-22',104),
(10,'Ankit',90000,32,'2019-12-01',103),
(11,'Sanjay',48000,27,'2023-01-15',101),
(12,'Rohit',52000,29,'2022-06-10',102),
(13,'Meera',72000,31,'2021-07-01',105),
(14,'Vikash',45000,24,'2024-03-10',101),
(15,'Pooja',95000,35,'2018-09-25',106);






CREATE TABLE Projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL UNIQUE,
    budget DECIMAL(12,2) NOT NULL
);

INSERT INTO Projects VALUES
(201,'E-Commerce Platform',500000),
(202,'AI Chatbot',350000),
(203,'HR Management System',200000),
(204,'Marketing Dashboard',250000),
(205,'Inventory Tracker',300000),
(206,'Fraud Detection System',700000),
(207,'Customer Analytics',450000);




CREATE TABLE Employee_Project (
    emp_id INT,
    project_id INT,
    hours_worked INT,

    PRIMARY KEY(emp_id, project_id),

    FOREIGN KEY(emp_id)
    REFERENCES Employees(emp_id),

    FOREIGN KEY(project_id)
    REFERENCES Projects(project_id)
);

INSERT INTO Employee_Project VALUES
(1,201,120),
(1,202,80),

(2,203,60),

(3,201,150),
(3,205,100),

(4,202,200),
(4,206,120),

(5,204,90),

(6,201,250),
(6,205,180),
(6,206,150),

(7,204,110),

(8,202,140),
(8,205,95),

(9,204,70),

(10,201,300),
(10,202,220),
(10,206,250),

(11,203,80),

(12,201,90),

(13,207,160),
(13,205,100),

(14,203,50),

(15,206,300),
(15,207,220);

SELECT * FROM Departments;

SELECT * FROM Employees;    

SELECT * FROM Projects;

SELECT * FROM Employee_Project;

use subquery_labs;                        --------- data base select

-- q1 max earned employee
 SELECT * from employees
 where salary = (SELECT max(salary) from employees)

--q2 min earned employee
select * from employees
where salary = ( select min(salary) from employees);

--q3 emp name more than avg salary

select * from employees
where salary > (select avg(salary) from employees)

-- Q4- emp who are working in it dept use dept id iun main and use dept name in sub query
select * from employees
where dept_id = (select dept_id from departments
where dept_name = "it" )

-- Q5 employees who are in the finance dept
select * from employees 
where dept_id = (select dept_id from departments where dept_name = "finance")

-- Q6 Find projects having the maximum budget 

select project_name from projects
where budget = (select max(budget) from projects)\

-- Q7 Find employees assigned to project "AI Chatbot".  use IN because sub queries returns more than 1 rows which is invalid
SELECT * from employees
where emp_id IN (SELECT emp_id from employee_project
WHERE project_id IN (SELECT project_id from projects
where project_name = "ai chatbot"))

-- Q8 Find employees working on either:
-- AI Chatbot
-- Inventory Tracker

SELECT * from employees where emp_id IN ( SELECT emp_id from employee_project
WHERE project_id IN ( SELECT project_id from projects
where project_name = "ai chatbot" or project_name = "inventory tracker"))


-- Q9- Find departments that currently have employees. its a reverse process form if no employees working then ise NOT in the first query
select project_name from projects 
WHERE project_id  IN (select project_id from employee_project 
WHERE emp_id IN (select emp_id from employees));
insert into projects(project_id,project_name,budget) VALUES
(211,"Logistics & Supply Chain",90000);


-- Level 3: NOT IN
-- Q10 -Find employees not assigned to any project.

select project_name from projects 
WHERE project_id NOT IN (select project_id from employee_project 
WHERE emp_id IN (select emp_id from employees));


-- q11 - Find departments having no employees.
select dept_name from departments
where dept_id not in (SELECT dept_id from employees);
insert into departments(dept_id,dept_name) VALUES
(109, "Saas");

use subquery_labs;
-- Q13 Find employees whose salary is greater than the average salary of their department.

select e.emp_name,e.salary, d.avg_salary from employees e
join(select dept_id, AVG(salary) as avg_salary from employees
GROUP BY dept_id ) d
ON d.dept_id = e.dept_id   -- for the relation that dept_id is required and the avg salary alias required for the comparision in the outer query or i can say it loop 

HAVING e.salary > d.avg_salary


-- using subqueries o9ly
select emp_name, salary from employees e
where salary > (select avg(salary) as avg_salary from employees where  e.dept_id = dept_id   )


-- Find employees whose salary is greater than the company average salary.
-- Find employees whose salary is equal to the maximum salary in their department.
-- Find departments whose average salary is greater than the company average salary.
select emp_name, salary from employees e                 ----1 done
where salary > (select avg(salary) as avg_salary from employees) 

select emp_name,salary,dept_id from employees e             ----2 done
where salary >= (select max(salary) from employees 
where dept_id = e.dept_id );
-- select max(salary), dept_id from employees where dept_id = 103;
-- select * from employees where emp_name = "priya"  -- for testing

-- Find departments whose average salary is greater than the company average salary.
SELECT d.dept_name, avg(e.salary) from departments d
JOIN employees e 
ON d.dept_id = e.dept_id
GROUP BY e.dept_id 
having avg(salary) > ( SELECT avg(salary) from employees )

-- #TESTING 
select avg(salary), dept_name from departments d       --this is avg of departments using groupby 
join employees e
ON e.dept_id = d.dept_id
GROUP BY d.dept_id



-- Question 1 ⭐⭐⭐ (Warm-up)
-- Show the employee names, department names, and salaries of employees who earn more than the average salary of the entire company.

SELECT d.dept_name,e.emp_name,e.salary from departments d
JOIN employees e 
ON d.dept_id = e.dept_id
WHERE e.salary > ( SELECT avg(salary) from employees )

-- Question 2 ⭐⭐⭐⭐
-- Show the department name along with the highest salary in that department, but only for departments whose highest salary is greater than the overall company average

1- avg of company
2 dept wise max(salary) whicgh is greater than 1st step which is sub query(1st step)
3-dept names with max salary

SELECT  d.dept_name, max(salary) from departments d 
JOIN employees e
on d.dept_id = e.dept_id
-- select dept_id, max(salary) from employees
GROUP BY e.dept_id
having max(salary) > (
    SELECT avg(salary) from employees
)

-- if asks the employee name also THEN
SELECT  d.dept_name,e.emp_name,e.salary from departments d 
JOIN employees e
on d.dept_id = e.dept_id
-- select dept_id, max(salary) from employees
where e.salary = (select max(salary) from employees
    where dept_id = e.dept_id
)
-- Find employees working on projects whose budget is greater than the average budget of all projects.
-- Find projects where the total hours worked by all employees are greater than the average total hours worked across all projects.
-- Show each employee along with:⭐⭐⭐⭐⭐ 
-- Employee Name
-- Salary
-- Department Average Salary
-- Difference between Employee Salary and Department Average Salary
-- Only show employees earning above their department average.

-- Question 10 ⭐⭐⭐⭐⭐⭐ (Capstone Challenge)
-- Build this report:
-- | Department | Employees | Avg Salary | Highest Salary | Total Projects | Total Hours |
-- Conditions:
-- Show only departments whose average salary is above the company average salary.
-- Only include departments having at least 2 employees.
-- Sort by total hours worked in descending order.
-- Concepts involved
-- ✅ JOIN (3–4 tables)
-- ✅ GROUP BY
-- ✅ COUNT
-- ✅ SUM
-- ✅ AVG
-- ✅ MAX
-- ✅ HAVING
-- ✅ Subquery
-- ✅ ORDER BY