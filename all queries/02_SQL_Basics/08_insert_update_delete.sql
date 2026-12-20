USE company_training;

INSERT INTO employees (emp_name, age, department, salary, city, dept_id)
VALUES ('Kavin', 24, 'IT', 32000, 'Chennai', 1);

SELECT * FROM employees WHERE emp_name = 'Kavin';

UPDATE employees
SET salary = 35000
WHERE emp_name = 'Kavin';

DELETE FROM employees
WHERE emp_name = 'Kavin';
