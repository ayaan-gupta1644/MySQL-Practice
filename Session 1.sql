create database college;
use college;
create table student(
name varchar (50),
id int primary key,
age int not null,
course varchar (10)
);
create table faculty(
name varchar (50),
id int primary key,
age int not null,
course varchar (10)
);
insert into student
(name,id,age,course)
values
("Ayaan",1644,19,"Btech"),
("Harshit",1234,20,"Btech"),
("Nikhil",4545,18,"Mtech"),
("Atishay",6767,19,"Barch"),
("Parth",0909,21,"BCA"),
("Aarush",4873,19,"BBA"),
("Virat",3456,19,"BA"),
("Charles",3333,19,"Bcom");
insert into faculty
(name,id,age,course)
values
("Neha",1717,44,"Btech"),
("Anu",7777,38,"Btech"),
("Nidhi",8888,38,"Mtech"),
("Mridula",2222,47,"Barch"),
("Kavita",1010,44,"BCA"),
("Sneha",9999,37,"BBA"),
("Lewis",4444,41,"BA"),
("Alonso",1818,45,"Bcom");
show tables;
select*from student;
select*from faculty;
select name from student;
select name from faculty;
select name,course from student;
select name,age from faculty;
select id,course from student;
select distinct course from student;
select distinct age from faculty;