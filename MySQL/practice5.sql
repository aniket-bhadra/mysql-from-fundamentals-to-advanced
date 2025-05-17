create database practice;
show databases;
use practice;

CREATE TABLE employees (
  id INT PRIMARY KEY,
  first_name VARCHAR(50),
  last_name VARCHAR(50),
  salary INT
);

INSERT INTO employees VALUES
(1, 'John', 'Smith', 5000),
(2, 'Alice', 'Jones', 6000),
(3, 'Mike', 'Bull', 5500),
(4, 'Sara', 'Lee', 7000),
(5, 'Tom', 'White', 4800);



select * from employees;

 -- Q1: Employees earning more than 'Bull'
select first_name, last_name, salary from employees where salary>
(select salary from employees where last_name="Bull");


drop table employees;

show tables;


