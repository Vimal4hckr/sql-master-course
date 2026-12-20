USE company_training;

ALTER TABLE employees ADD COLUMN work_email VARCHAR(150);
ALTER TABLE employees MODIFY COLUMN work_email VARCHAR(200);
ALTER TABLE employees RENAME COLUMN work_email TO email;
ALTER TABLE employees DROP COLUMN email;

-- TRUNCATE permanently removes all rows but keeps the table.
-- Example: TRUNCATE TABLE temporary_practice;

-- DROP permanently removes the table and its data.
-- Example: DROP TABLE temporary_practice;
