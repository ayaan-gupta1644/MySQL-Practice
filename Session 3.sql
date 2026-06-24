use university;
select count(*) from student;
select count(*) from faculty;
select avg(marks) from student;
select max(marks) from student;
select min(marks) from student;
select max(marks) - min(marks) as difference from student;
select city, count(*) from student group by city;
select course, avg(marks) from student group by course;
select city, avg(marks) from student group by city;
select city, max(marks) from student where city="Delhi";
select city, count(*) from faculty group by city having count(*)>1;
select course, avg(marks) from student group by course having avg(marks)>80;
update student set city = "Gurgaon" where id=1008;
select * from student;
delete from student where id=1003;
delete from student where city="Delhi" and id between 1000 and 2000;

