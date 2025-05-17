
create table dept(
	id int primary key,
	name varchar(50)
);

show tables;
drop table teacher;
create table teacher(
	id int primary key,
    name varchar(50),
    dept_id int,
    foreign key(dept_id) references dept(id)
    on update cascade
    on delete cascade
    );
    
    drop table teacher;
    drop table dept;
    insert into dept (id,name) values (101,"English"),(102, "CO");
    
    insert into teacher (id,name,dept_id)
    values 
    (10, "Rajib",101),
    (11, "Debshekar",102);
    
    insert into
    dept
    values
    (205, "temp");
    
    
    insert into 
    teacher
    values
    (22, "bs",205);
    
    select * from teacher;
    alter table teacher change column names name varchar(50);
    
    alter table student rename to students;
    show tables;
    delete from dept where id=205;
    update dept set id=103 where id=102;
    select * from dept;
    
    show tables;
    
    alter table students add column age int not null default 19;
    alter table students modify column age varchar(2);
    alter table students change column age stu_age int;
    select * from student;
    
    truncate table teacher;
    alter table students rename to student;
    alter table students drop column stu_age; 
    insert into students (rollno, name,marks,stu_age) values(305, "bob",68,100);
    select * from teacher;
    
    
    
    
    select * from teacher;
    truncate table teacher;
    
    select * from student;
    alter table student change name full_name varchar(50);
    delete from student where marks<80;
    alter table student drop column grade;