USE company_training;

-- SELF JOIN: pairs of employees who belong to the same department.
SELECT e1.emp_name AS employee_one,
       e2.emp_name AS employee_two,
       e1.department
FROM employees e1
JOIN employees e2
  ON e1.dept_id = e2.dept_id
 AND e1.emp_id < e2.emp_id;

-- CROSS JOIN: every employee paired with every department.
SELECT e.emp_name, d.department_name
FROM employees e
CROSS JOIN departments d;
