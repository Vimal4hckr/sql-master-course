USE company_training;

DROP PROCEDURE IF EXISTS GetEmployeesByDepartment;

DELIMITER //

CREATE PROCEDURE GetEmployeesByDepartment(IN input_department VARCHAR(50))
BEGIN
    SELECT emp_id, emp_name, department, salary
    FROM employees
    WHERE department = input_department;
END //

DELIMITER ;

CALL GetEmployeesByDepartment('IT');
