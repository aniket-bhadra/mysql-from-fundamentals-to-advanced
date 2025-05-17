create database practice;
use practice;
CREATE TABLE employees (
  id INT PRIMARY KEY,
  first_name VARCHAR(50),
  last_name VARCHAR(50),
  salary INT
);

INSERT INTO employees VALUES
(1, 'Rick', 'Grimes', 4000),
(2, 'Daryl', 'Dixon', 6000),
(3, 'Maggie', 'Greene', 5500),
(4, 'Glenn', 'Rhee', 5000),
(5, 'Carol', 'Peletier', 7000);	

-- Q3: Employees earning above average salary
select first_name, last_name,salary from employees where salary> 
(select avg(salary) from employees); 

drop table employees;