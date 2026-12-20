USE company_training;

SELECT CURRENT_DATE(), CURRENT_TIME(), NOW();
SELECT YEAR(CURRENT_DATE()) AS current_year;
SELECT MONTH(CURRENT_DATE()) AS current_month;
SELECT DAY(CURRENT_DATE()) AS current_day;
SELECT DATEDIFF('2026-12-31', CURRENT_DATE()) AS days_until_year_end;
SELECT DATE_ADD(CURRENT_DATE(), INTERVAL 7 DAY) AS date_after_7_days;
SELECT DATE_SUB(CURRENT_DATE(), INTERVAL 1 MONTH) AS date_one_month_ago;

SELECT * FROM employees WHERE city IS NULL;
SELECT * FROM employees WHERE city IS NOT NULL;
SELECT emp_name, COALESCE(city, 'Not Provided') AS city_name FROM employees;
SELECT emp_name, IFNULL(city, 'Not Provided') AS city_name FROM employees;
SELECT NULLIF('Unknown', 'Unknown') AS null_result;
