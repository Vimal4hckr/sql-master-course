USE company_training;

SELECT * FROM employees;
SELECT emp_id, emp_name FROM employees;
SELECT emp_name, department, salary FROM employees;
SELECT DISTINCT department FROM employees;
SELECT DISTINCT city FROM employees;

SELECT emp_name AS employee_name,
       salary AS monthly_salary
FROM employees;
