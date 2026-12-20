USE company_training;

SELECT e.emp_name, d.department_name
FROM employees e
INNER JOIN departments d ON e.dept_id = d.dept_id;

SELECT e.emp_name, d.department_name
FROM employees e
LEFT JOIN departments d ON e.dept_id = d.dept_id;

SELECT e.emp_name, d.department_name
FROM employees e
RIGHT JOIN departments d ON e.dept_id = d.dept_id;

SELECT e.emp_name, d.department_name, e.salary
FROM employees e
INNER JOIN departments d ON e.dept_id = d.dept_id;
