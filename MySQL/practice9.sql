show tables;
USE practice;
CREATE TABLE employees (
  id INT PRIMARY KEY,
  first_name VARCHAR(50),
  last_name VARCHAR(50),
  job_title VARCHAR(50),
  salary INT
);

INSERT INTO employees VALUES
(1, 'Bruce', 'Wayne', 'SH_CLERK', 3000),
(2, 'Clark', 'Kent', 'SH_CLERK', 3200),
(3, 'Diana', 'Prince', 'SA_REP', 5000),
(4, 'Barry', 'Allen', 'SA_REP', 3500),
(5, 'Arthur', 'Curry', 'IT_PROG', 5500);

-- Q4: Employees earning more than any 'SH_CLERK'

select first_name,last_name,salary from employees where salary>
(select salary from employees where job_title="SH_CLERK" limit 1);

select MIN(salary) from employees where job_title="SH_CLERK";



select * from employees;
START transaction;
savepoint initial;
INSERT INTO employees VALUES (22222, 'Diana', 'Prince', 'SA_REP', 5000);
savepoint inserted;
commit;

update employees set salary=99999999 where id=3;
savepoint updated;
delete from employees where id=501;

rollback to updated;

