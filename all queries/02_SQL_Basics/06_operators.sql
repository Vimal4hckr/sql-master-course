USE company_training;

SELECT * FROM employees WHERE salary >= 30000 AND salary <= 50000;
SELECT * FROM employees WHERE department = 'IT' OR department = 'HR';
SELECT * FROM employees WHERE NOT city = 'Chennai';
SELECT * FROM employees WHERE department NOT IN ('IT', 'HR');
SELECT * FROM employees WHERE salary <> 40000;
SELECT * FROM employees WHERE age > 25 AND city = 'Chennai';
