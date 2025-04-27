select * from employees;

update employees
set salary=970000
where emp_id=4;


CREATE OR REPLACE PROCEDURE update_emp_salary(

    p_employee_id INT,

    p_new_salary NUMERIC

)

LANGUAGE plpgsql

AS $$

BEGIN

    UPDATE employees

    SET salary = p_new_salary

    WHERE emp_id = p_employee_id;

END;

$$;



call update_emp_salary(1,75000);
select * from employees order by emp_id;



