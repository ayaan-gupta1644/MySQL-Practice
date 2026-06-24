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
select * from student 
where age > 19;
select * from student
where age > 18 and course="Btech";
select * from student
where age > 19 or course="Mtech";
select * from student
where not course = "Btech";
select * from student
order by age asc;
select * from student
order by age desc;
select * from faculty
limit 5;
select * from student
where age between 18 and 19;
select * from student
where course in ("BCA", "Btech", "Mtech");
select * from student
where name like "A%";