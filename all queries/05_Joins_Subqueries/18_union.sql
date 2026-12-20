USE company_training;

SELECT city AS place FROM employees
UNION
SELECT location FROM departments;

SELECT city AS place FROM employees
UNION ALL
SELECT location FROM departments;
