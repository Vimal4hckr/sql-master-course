USE company_training;

SELECT salary, ROUND(salary / 12, 2) AS monthly_amount FROM employees;
SELECT salary, CEIL(salary / 12) AS rounded_up FROM employees;
SELECT salary, FLOOR(salary / 12) AS rounded_down FROM employees;
SELECT salary, ABS(salary - 40000) AS difference_from_40000 FROM employees;
SELECT salary, MOD(salary, 1000) AS remainder_value FROM employees;
