USE company_training;

SELECT * FROM employees WHERE department = 'IT';
SELECT * FROM employees WHERE salary > 30000;
SELECT * FROM employees WHERE age >= 25;
SELECT * FROM employees WHERE city = 'Chennai';
SELECT * FROM employees WHERE salary BETWEEN 30000 AND 50000;
SELECT * FROM employees WHERE department IN ('IT', 'HR');
SELECT * FROM employees WHERE emp_name LIKE 'A%';
SELECT * FROM employees WHERE emp_name LIKE '%a';
