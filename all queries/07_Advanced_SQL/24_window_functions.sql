USE company_training;

SELECT emp_name, department, salary,
       ROW_NUMBER() OVER (ORDER BY salary DESC) AS row_number_value
FROM employees;

SELECT emp_name, department, salary,
       RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM employees;

SELECT emp_name, department, salary,
       DENSE_RANK() OVER (ORDER BY salary DESC) AS dense_salary_rank
FROM employees;

SELECT emp_name, department, salary,
       DENSE_RANK() OVER (PARTITION BY department ORDER BY salary DESC) AS department_rank
FROM employees;

SELECT emp_name, salary,
       SUM(salary) OVER (ORDER BY emp_id) AS running_salary_total
FROM employees;

SELECT emp_name, salary,
       LAG(salary) OVER (ORDER BY emp_id) AS previous_salary,
       LEAD(salary) OVER (ORDER BY emp_id) AS next_salary
FROM employees;
