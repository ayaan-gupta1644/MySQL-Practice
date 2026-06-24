create database university;
use university;
create table student(
name varchar (50),
id int primary key,
age int not null,
course varchar (10),
marks int,
city varchar (50)
);
create table faculty(
name varchar (50),
id int primary key,
age int not null,
course varchar (10),
city varchar (50)
);
insert into student
(name, id, age, course, marks, city)
values
("Ayaan",1001,19,"Btech",95,"Faridabad"),
("Harshit",1002,20,"Btech",65,"Panipat"),
("Nikhil",1003,18,"Mtech",91,"Indore"),
("Atishay",1004,19,"Barch",98,"Pune"),
("Parth",1005,21,"BCA",88,"Faridabad"),
("Aarush",1006,22,"BBA",78,"Delhi"),
("Virat",1007,18,"BA",88,"Delhi"),
("Charles",1008,23,"Bcom",85,"Monaco");
insert into faculty
(name,id,age,course,city)
values
("Neha",1717,44,"Btech","Faridabad"),
("Anu",7777,38,"Btech","Delhi"),
("Nidhi",8888,38,"Mtech","Chandigarh"),
("Mridula",2222,47,"Barch","Rohtak"),
("Kavita",1010,44,"BCA","Faridabad"),
("Sneha",9999,37,"BBA","Patna"),
("Lewis",4444,41,"BA","Silverstone"),
("Alonso",1818,45,"Bcom","Barcelona");
select * from student
where name like "A%";
select * from student
where course = "Btech" and marks > 80;
select * from student
where name like "A%" or name like "H%";
select * from student
where age > 19 order by marks desc limit 1;
select * from student
where name like "A%" and marks > 90;
select marks from student
where id = 1002 and city="Panipat";
select name, marks from student
where marks>80 and id>1004;