USE company_training;

SELECT emp_name, salary,
       CASE
           WHEN salary >= 50000 THEN 'High'
           WHEN salary >= 35000 THEN 'Medium'
           ELSE 'Entry'
       END AS salary_category
FROM employees;

SELECT emp_name,
       CASE
           WHEN age < 25 THEN 'Below 25'
           WHEN age BETWEEN 25 AND 30 THEN '25 to 30'
           ELSE 'Above 30'
       END AS age_group
FROM employees;
