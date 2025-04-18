select * from student as s right join course as c on s.id=c.id;

show databases;
use college;
show tables;
select * from student;
create view v1 as
select full_name,rollno from student;

select * from v1;

CREATE USER rohit IDENTIFIED BY '123456';
grant select on v1 to rohit;


create database degree;
use degree;

create table student(
id int primary key,
name varchar(50)
);

insert into student (id,name) values (101, "adam"), (102, "bob"), (103, "casey");

create table course(
id int primary key,
course_name varchar(30)
);
insert into course(id, course_name) values(102, "english"), (105, "math"), (103, "science"),(107, "computerScience");

select * from student inner join course on student.id=course.id;

select * from student as s inner join course as c on s.id=c.id;
show tables;
select * from student;
select * from course;
select name,course_name from student inner join course on student.id=course.id;
select * from student as a inner join course as b on a.id=b.id;

select * from student as s left join course as c on s.id=c.id;
select * from student as s right join course as c on s.id=c.id;









use degree;
select course_name from course group by course_name;
select * from student as s left join course as c on s.id=c.id where c.course_name is null;

select * from student right join course on student.id=course.id where student.id is null;

use college;
select * from student;
select city,max(marks) as m from student group by city having m>=97;
select full_name from student where marks>=97;

show tables;
select * from course;
select * from student;
select name from student
union
select course_name from course;

select * from student as s left join course as c on s.id=c.id
union
select * from student as s right join course as c on s.id=c.id;

CREATE TABLE employee(
id INT PRIMARY KEY,
name VARCHAR(50),
manager_id INT
);
INSERT INTO employee (id, name, manager_id)
VALUES
(101, "adam", 103),
(102, "bob", 104),
(103, "casey", NULL),
(104, "donald", 103);

select * from employee;
select * from employee as a join employee as b on a.id=b.manager_id; 

select * from student as s left join course as c on s.id=c.id 
union
select * from student as s right join course as c on s.id=c.id;

select * from employee union select * from employee;






show databases;

use college;
show tables;

select * from student;

select full_name,marks from student where marks> (select avg(marks) from student);

select full_name,rollno from student where rollno %2=0;

select full_name from student where marks = (
select max(marks) from student where city="delhi");


select max(marks) from (select marks from student where city="delhi") as temp
;
select full_name from (
select max(marks) from student where city="delhi") as t;


select * from student;
select full_name from student where marks > (
select avg(marks) from student);





select * from student;
create view view1 as
select rollno,full_name,marks from student;

select * from view1;
drop view view1;



show databases;


update view1 set marks=0 where rollno=103;
