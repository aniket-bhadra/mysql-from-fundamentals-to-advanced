create table student(
rollno int primary key,
name varchar(50),
marks int not null,
grade varchar(1),
city varchar(20)
);

select avg(marks),count(rollno)from student;

select * from student;
select city, avg(marks) as avg from student group by city order by avg desc;
select city, avg(marks) from student group by city;

select city,count(rollno) from student group by city;
select city,count(city) from student group by city;
select grade,count(grade) from student group by grade;

select city,count(city) from student group by city having max(marks)>90;
select * from student;
select city from student where marks>80 group by city having max(marks)>=96 limit 1;

select city,avg(marks) from student group by city;
select * from student;

select grade,count(rollno) from student group by grade;

select city from student where grade="A" group by city;



set SQL_SAFE_UPDATES=0;
update student set grade="O" where grade="A";
SELECT * from student;

ALTER TABLE student ADD COLUMN age VARCHAR(3);

update student set grade="b" where marks between 80 and 90;

update student set marks=92 where rollno=105;


update student set marks=marks+1;




update student set marks=12 where rollno=106;
select * from student;

alter table student drop column age;
update student set grade="O" where marks>90;

DELETE FROM student 
WHERE
    marks < 33;