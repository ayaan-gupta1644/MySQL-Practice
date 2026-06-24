create database school;
use school;
create table student(
name varchar (50),
age int not null,
class int,
id int primary key,
marks int,
city varchar (50)
);
insert into student
(name, age, class, id, marks, city)
values
('Aarav Sharma', 15, 10, 1001, 88, 'Delhi'),
('Diya Patel', 16, 11, 1002, 92, 'Mumbai'),
('Arjun Nair', 14, 9, 1003, 74, 'Bengaluru'),
('Ananya Iyer', 15, 10, 1004, 95, 'Chennai'),
('Vihaan Gupta', 16, 11, 1005, 81, 'Kolkata'),
('Isha Reddy', 17, 12, 1006, 89, 'Hyderabad'),
('Sai Kumar', 15, 10, 1007, 65, 'Pune'),
('Riya Sen', 14, 9, 1008, 78, 'Kolkata'),
('Aditya Rao', 16, 11, 1009, 91, 'Bengaluru'),
('Kavya Joshi', 15, 10, 1010, 84, 'Ahmedabad'),
('Rohan Verma', 17, 12, 1011, 62, 'Delhi'),
('Meera Mishra', 16, 11, 1012, 97, 'Lucknow'),
('Dev Singh', 14, 9, 1013, 85, 'Jaipur'),
('Sanya Malhotra', 15, 10, 1014, 79, 'Mumbai'),
('Kabir Mehta', 17, 12, 1015, 93, 'Surat'),
('Anika Das', 15, 10, 1016, 88, 'Kolkata'),
('Rahul Pillai', 16, 11, 1017, 71, 'Kochi'),
('Tara Hegde', 14, 9, 1018, 90, 'Bengaluru'),
('Siddharth Bose', 17, 12, 1019, 83, 'Kolkata'),
('Kriti Deshmukh', 15, 10, 1020, 76, 'Nagpur'),
('Aryan Kapoor', 16, 11, 1021, 89, 'Chandigarh'),
('Neha Saxena', 14, 9, 1022, 94, 'Bhopal'),
('Yash Choudhary', 17, 12, 1023, 68, 'Indore'),
('Tanvi Bhat', 15, 10, 1024, 82, 'Goa'),
('Manish Tiwari', 16, 11, 1025, 75, 'Patna'),
('Shruti Kulkarni', 17, 12, 1026, 96, 'Pune'),
('Aman Ali', 14, 9, 1027, 61, 'Kanpur'),
('Prisha Roy', 15, 10, 1028, 87, 'Ranchi'),
('Vivek Menon', 16, 11, 1029, 80, 'Thiruvananthapuram'),
('Aditi Dubey', 17, 12, 1030, 92, 'Varanasi');
select * from student;
select name, class from student;
select marks from student;
select distinct city from student;
select * from student
where marks>80;
select * from student
where city='Delhi';
select * from student
where age between 15 and 18;
select * from student
where city='Delhi' or city='Nagpur';
select * from student
where name like 'A%';
select * from student
where marks>75 and city='Delhi';
select * from student
where marks between 70 and 90 order by marks desc;
select * from student
where city in ("Delhi", "Goa", "Nagpur") and marks>70;
select * from student
order by marks desc limit 3;
select * from student
where name like 'A%' and marks>75 or name like 'S%' and marks>75;
select name, city, marks from student
where age between 16 and 18 order by marks desc;