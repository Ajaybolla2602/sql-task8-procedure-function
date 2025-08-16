USE task8_db;

DELIMITER $$

CREATE PROCEDURE IncreaseSalaryByDept(
    IN dept_name VARCHAR(50),
    IN percent_increase DECIMAL(5,2)
)
BEGIN
    UPDATE employees
    SET salary = salary + (salary * percent_increase / 100)
    WHERE department = dept_name;
END $$

DELIMITER ;

SHOW PROCEDURE STATUS WHERE Db = 'task8_db';

SET SQL_SAFE_UPDATES = 0;

CALL IncreaseSalaryByDept('IT', 10);
SELECT * FROM employees;

DELIMITER $$

CREATE FUNCTION GetAnnualSalary(emp INT)
RETURNS DECIMAL(12,2)
DETERMINISTIC
BEGIN
    DECLARE annual_salary DECIMAL(12,2);
    SELECT salary * 12 INTO annual_salary
    FROM employees
    WHERE emp_id = emp;
    RETURN annual_salary;
END $$

DELIMITER ;

SELECT emp_name, GetAnnualSalary(emp_id) AS annual_salary
FROM employees;


