select * from employees;

select concat_ws(':',emp_id,fname,upper(dept)) from employees;

select concat(left(dept,1),emp_id),fname from employees;

select distinct dept from employees;

select * from employees order by salary desc;

select * from employees limit 3;

select * from employees where fname like 'A%';

select * from employees where length(lname)=4;

select * from employees where lname like '_____';

select count(emp_id) from employees;

select dept,count(emp_id) from employees group by dept;

select * from employees order by salary limit 1;
select min(salary) from employees;

select * from employees where salary=
(select min(salary) from employees);

select * from employees where salary in (
select min(salary) from employees);


select dept,sum(salary) from employees group by dept having dept='Marketing';

select sum(salary) from employees where dept='Marketing';
select dept, avg(salary) from employees group by dept;