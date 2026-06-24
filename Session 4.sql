use college;

create table student_new(
student_id int primary key,
name varchar(50),
faculty_id int,
foreign key(faculty_id)
references faculty (id),
course varchar (50)
);

desc faculty;
insert into student_new
values
(1, "Abhishekh", 1717, "Btech");
insert into student_new
values
(2, "Abhishekh", 7777, "BCA");
select * from student_new;

create table student_cascade(
student_id int primary key,
name varchar(50),
faculty_id int,
foreign key(faculty_id)
references faculty (id)
on delete cascade 
);

insert into student_cascade
values
(1, "Abhishekh", 1010);
insert into student_cascade
values
(2, "Abhishekh", 9999);
select * from student_cascade;
delete from faculty where id = 1010;
alter table student add email varchar (50);
update student set email = "ayaan@gmail.com" where id = 1644;
