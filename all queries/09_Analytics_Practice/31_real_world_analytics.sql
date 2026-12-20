USE company_training;

-- 1. Department-wise employee count and payroll
SELECT department, COUNT(*) AS employee_count, SUM(salary) AS total_salary
FROM employees
GROUP BY department;

-- 2. Rank employees by salary within each department
SELECT emp_name, department, salary,
       DENSE_RANK() OVER (PARTITION BY department ORDER BY salary DESC) AS department_salary_rank
FROM employees;

-- 3. Running payroll total
SELECT emp_name, salary,
       SUM(salary) OVER (ORDER BY emp_id) AS running_total
FROM employees;

-- 4. Salary band classification
SELECT emp_name, salary,
       CASE
           WHEN salary >= 50000 THEN 'High'
           WHEN salary >= 35000 THEN 'Medium'
           ELSE 'Low'
       END AS salary_band
FROM employees;

-- 5. City-wise employee count
SELECT city, COUNT(*) AS employee_count
FROM employees
GROUP BY city
ORDER BY employee_count DESC;

-- 6. Employees earning above their department average
WITH department_average AS (
    SELECT dept_id, AVG(salary) AS average_salary
    FROM employees
    GROUP BY dept_id
)
SELECT e.emp_name, e.department, e.salary, da.average_salary
FROM employees e
JOIN department_average da ON e.dept_id = da.dept_id
WHERE e.salary > da.average_salary;

-- 7. Department share of total payroll
SELECT department,
       SUM(salary) AS department_salary,
       ROUND(100 * SUM(salary) / (SELECT SUM(salary) FROM employees), 2) AS payroll_percentage
FROM employees
GROUP BY department;
