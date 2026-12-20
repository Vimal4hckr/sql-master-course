USE company_training;

SELECT emp_name, UPPER(emp_name) AS uppercase_name FROM employees;
SELECT emp_name, LOWER(emp_name) AS lowercase_name FROM employees;
SELECT emp_name, LENGTH(emp_name) AS byte_length FROM employees;
SELECT emp_name, CHAR_LENGTH(emp_name) AS character_count FROM employees;
SELECT emp_name, CONCAT(emp_name, ' - ', department) AS employee_details FROM employees;
SELECT emp_name, SUBSTRING(emp_name, 1, 3) AS short_name FROM employees;
SELECT TRIM('   SQL Course   ') AS trimmed_text;
SELECT REPLACE(emp_name, 'a', '@') AS replaced_name FROM employees;
