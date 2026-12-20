CREATE DATABASE IF NOT EXISTS company_training;
USE company_training;

CREATE TABLE IF NOT EXISTS departments (
    dept_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(50) NOT NULL UNIQUE,
    location VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS employees (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_name VARCHAR(100) NOT NULL,
    age INT,
    department VARCHAR(50),
    salary DECIMAL(10,2),
    city VARCHAR(50),
    dept_id INT,
    CONSTRAINT fk_employees_department
        FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

INSERT INTO departments (department_name, location)
VALUES
('IT', 'Chennai'),
('HR', 'Coimbatore'),
('Finance', 'Bengaluru'),
('Marketing', 'Madurai'),
('Sales', 'Chennai')
ON DUPLICATE KEY UPDATE location = VALUES(location);

INSERT INTO employees (emp_name, age, department, salary, city, dept_id)
SELECT seed.emp_name, seed.age, seed.department, seed.salary, seed.city, seed.dept_id
FROM (
    SELECT 'Arun' AS emp_name, 25 AS age, 'IT' AS department, 45000.00 AS salary, 'Chennai' AS city, 1 AS dept_id
    UNION ALL SELECT 'Priya', 28, 'HR', 35000.00, 'Coimbatore', 2
    UNION ALL SELECT 'Kumar', 30, 'IT', 55000.00, 'Bengaluru', 1
    UNION ALL SELECT 'Divya', 24, 'Finance', 30000.00, 'Chennai', 3
    UNION ALL SELECT 'Rahul', 27, 'Marketing', 40000.00, 'Madurai', 4
    UNION ALL SELECT 'Sneha', 26, 'IT', 50000.00, 'Coimbatore', 1
    UNION ALL SELECT 'Vijay', 32, 'Sales', 60000.00, 'Chennai', 5
    UNION ALL SELECT 'Meena', 29, 'HR', 38000.00, 'Bengaluru', 2
    UNION ALL SELECT 'Ajay', 23, 'Finance', 28000.00, 'Madurai', 3
    UNION ALL SELECT 'Nisha', 31, 'Marketing', 42000.00, 'Chennai', 4
) AS seed
WHERE NOT EXISTS (
    SELECT 1 FROM employees e WHERE e.emp_name = seed.emp_name
);

SELECT * FROM departments;
SELECT * FROM employees;
