select fname,salary,sum(salary) over(order by salary) from  employees;
--running sum

--running avg
select fname,salary,avg(salary)over(order by salary) from employees;
--window functinos enable complex analytics lie running sum, moving averages

select row_number() over(order by fname), fname,lname from employees;
--this gives row number of each row & ordered the rows by fname

--parition each row based on dept, and give row number of each partition
select row_number() over(partition by dept),fname,lname,dept from employees;


--rank the employees based on salary
select fname,lname, rank() over(order by salary desc) from employees;


--show differences of previous column
select fname,salary, lead(salary) over(order by salary desc) from employees

--so with this help we can find the difference
select fname,salary, (salary-lead(salary) over(order by salary desc)) as salary_diff from employees