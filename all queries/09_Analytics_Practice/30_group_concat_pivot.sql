USE company_training;

SELECT department,
       GROUP_CONCAT(emp_name ORDER BY emp_name SEPARATOR ', ') AS employee_names
FROM employees
GROUP BY department;

-- MySQL pivot-style report using conditional aggregation.
SELECT
    SUM(CASE WHEN department = 'IT' THEN 1 ELSE 0 END) AS it_count,
    SUM(CASE WHEN department = 'HR' THEN 1 ELSE 0 END) AS hr_count,
    SUM(CASE WHEN department = 'Finance' THEN 1 ELSE 0 END) AS finance_count,
    SUM(CASE WHEN department = 'Marketing' THEN 1 ELSE 0 END) AS marketing_count,
    SUM(CASE WHEN department = 'Sales' THEN 1 ELSE 0 END) AS sales_count
FROM employees;
