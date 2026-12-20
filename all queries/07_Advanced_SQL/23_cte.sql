USE company_training;

WITH department_summary AS (
    SELECT department, COUNT(*) AS employee_count, AVG(salary) AS average_salary
    FROM employees
    GROUP BY department
)
SELECT department, employee_count, ROUND(average_salary, 2) AS average_salary
FROM department_summary
WHERE average_salary > 30000;

WITH salary_summary AS (
    SELECT AVG(salary) AS average_salary
    FROM employees
)
SELECT e.*
FROM employees e
CROSS JOIN salary_summary s
WHERE e.salary > s.average_salary;
