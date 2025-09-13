CREATE DATABASE employessjoin;

USE employessjoin;

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    dept_id INT,
    manager_id INT
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100),
    dept_id INT
);

CREATE TABLE employee_projects (
    emp_id INT,
    project_id INT,
    PRIMARY KEY (emp_id, project_id)
);

INSERT INTO
    departments (dept_id, dept_name)
VALUES (1, 'HR'),
    (2, 'IT'),
    (3, 'Finance'),
    (4, 'Marketing');

INSERT INTO
    employees (
        emp_id,
        emp_name,
        dept_id,
        manager_id
    )
VALUES (1, 'Alice', 1, NULL),
    (2, 'Bob', 1, 1),
    (3, 'Charlie', 2, 1),
    (4, 'David', 3, 2),
    (5, 'Eva', NULL, NULL);

INSERT INTO
    projects (
        project_id,
        project_name,
        dept_id
    )
VALUES (101, 'Website Revamp', 2),
    (102, 'Hiring Drive', 1),
    (103, 'Budget Analysis', 3),
    (104, 'Market Study', NULL);

INSERT INTO
    employee_projects (emp_id, project_id)
VALUES (1, 101),
    (1, 102),
    (2, 102),
    (3, 101),
    (4, 103);

SELECT * FROM employees;

SELECT * FROM departments;

SELECT * FROM projects;

SELECT * FROM employee_projects;

-- inner join
SELECT e.emp_id, e.emp_name, d.dept_name
FROM employees e
    INNER JOIN departments d ON e.dept_id = d.dept_id;


-- left join
SELECT e.emp_id, e.emp_name, d.dept_name
FROM employees e
    LEFT JOIN departments d ON e.dept_id = d.dept_id;

-- right join
SELECT e.emp_id, e.emp_name, d.dept_name
FROM employees e
    RIGHT JOIN departments d ON e.dept_id = d.dept_id;

-- union
SELECT e.emp_id, e.emp_name, d.dept_name
FROM employees e
    LEFT JOIN departments d ON e.dept_id = d.dept_id
UNION
SELECT e.emp_id, e.emp_name, d.dept_name
FROM employees e
    RIGHT JOIN departments d ON e.dept_id = d.dept_id;


-- cross join
SELECT e.emp_name, p.project_name
FROM employees e
    CROSS JOIN projects p;

-- left join
SELECT
    e.emp_id AS EmployeeID,
    e.emp_name AS EmployeeName,
    m.emp_name AS ManagerName
FROM employees e
    LEFT JOIN employees m ON e.manager_id = m.emp_id;

-- Inner join
SELECT e.emp_name, p.project_name
FROM
    employees e
    INNER JOIN employee_projects ep ON e.emp_id = ep.emp_id
    INNER JOIN projects p ON ep.project_id = p.project_id;
