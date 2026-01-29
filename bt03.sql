CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    emp_name VARCHAR(100),
    job_level INT,
    salary NUMERIC
);

--1

CREATE OR REPLACE PROCEDURE adjust_salary(
    IN p_emp_id INT,
    OUT p_new_salary NUMERIC
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_salary NUMERIC;
    v_level INT;
BEGIN
    
    SELECT salary, job_level
    INTO v_salary, v_level
    FROM employees
    WHERE emp_id = p_emp_id;

    
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Employee % not found', p_emp_id;
    END IF;


    IF v_level = 1 THEN
        p_new_salary := v_salary * 1.05;
    ELSIF v_level = 2 THEN
        p_new_salary := v_salary * 1.10;
    ELSIF v_level = 3 THEN
        p_new_salary := v_salary * 1.15;
    ELSE
        RAISE EXCEPTION 'Invalid job_level %', v_level;
    END IF;


    UPDATE employees
    SET salary = p_new_salary
    WHERE emp_id = p_emp_id;
END;
$$;
--2
CALL adjust_salary(3, NULL);