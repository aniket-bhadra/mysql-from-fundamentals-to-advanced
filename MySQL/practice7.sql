

CREATE TABLE departments (
  dept_id INT PRIMARY KEY,
  location VARCHAR(100)
);

CREATE TABLE managers (
  mgr_id INT PRIMARY KEY,
  dept_id INT,
  FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE employees (
  emp_id INT PRIMARY KEY,
  first_name VARCHAR(50),
  last_name VARCHAR(50),
  manager_id INT,
  FOREIGN KEY (manager_id) REFERENCES managers(mgr_id)
);







INSERT INTO departments VALUES
(1, 'United States'),
(2, 'Canada'),
(3, 'India');

INSERT INTO managers VALUES
(101, 1),
(102, 2),
(103, 3);

INSERT INTO employees VALUES
(201, 'Sam', 'Adams', 101),
(202, 'Jane', 'Doe', 102),
(203, 'Harry', 'Potter', 103),
(204, 'Emma', 'Stone', 101);

-- Q2: Employees with managers in US-based departments
select first_name,last_name from employees where manager_id=
(select m.mgr_id  from managers as m inner join departments as d on m.dept_id=d.dept_id where d.location="United States");

drop database practice;