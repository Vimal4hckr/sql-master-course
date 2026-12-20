USE company_training;

SELECT department,
       COUNT(*) AS total_employees,
       SUM(CASE WHEN salary >= 40000 THEN 1 ELSE 0 END) AS employees_earning_40000_plus,
       SUM(CASE WHEN city = 'Chennai' THEN 1 ELSE 0 END) AS chennai_employees,
       SUM(CASE WHEN salary >= 40000 THEN salary ELSE 0 END) AS salary_total_40000_plus
FROM employees
GROUP BY department;

SELECT COUNT(DISTINCT department) AS unique_departments,
       COUNT(DISTINCT city) AS unique_cities
FROM employees;
