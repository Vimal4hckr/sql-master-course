USE company_training;

CREATE OR REPLACE VIEW employee_public_view AS
SELECT emp_id, emp_name, department, city
FROM employees;

SELECT * FROM employee_public_view;

CREATE INDEX idx_employees_department ON employees(department);
CREATE INDEX idx_employees_salary ON employees(salary);

SHOW INDEX FROM employees;

-- Remove an index only when it is no longer needed:
-- DROP INDEX idx_employees_salary ON employees;
