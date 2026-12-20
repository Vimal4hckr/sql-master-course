USE company_training;

DROP FUNCTION IF EXISTS AnnualSalary;

DELIMITER //

CREATE FUNCTION AnnualSalary(monthly_salary DECIMAL(10,2))
RETURNS DECIMAL(12,2)
DETERMINISTIC
NO SQL
RETURN monthly_salary * 12 //

DELIMITER ;

SELECT emp_name, salary, AnnualSalary(salary) AS annual_salary
FROM employees;
