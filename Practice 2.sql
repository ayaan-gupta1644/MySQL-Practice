create database cars;
use cars;
create table stock(
company varchar (50),
model varchar (50),
year int,
price int
);
insert into stock
(company, model, year, price)
values
('Mercedes', 'S-Class', 2020, 120000),
('BMW', '7 Series', 2022, 115000),
('Audi', 'A8', 2014, 110000),
('Lexus', 'LS 500', 2017, 105000),
('Jaguar', 'XJ', 2019, 98000),
('Porsche', 'Panamera', 2023, 130000),
('Tesla', 'Model S Plaid', 2021, 125000),
('Maserati', 'Quattroporte', 2024, 102000),
('Bentley', 'Flying Spur', 2013, 210000),
('BMW', 'M5', 2017, 315000),
('Ferrari', 'Roma', 2019, 250000),
('Aston Martin', 'DB11', 2021, 220000),
('McLaren', 'GT', 2019, 210000),
('Lamborghini', 'Huracán Evo', 2019, 260000),
('Bugatti', 'Chiron', 2016, 3000000),
('Mercedes', 'Maybach GLS', 2019, 175000),
('BMW', 'i7', 2023, 120000),
('Audi', 'RS7', 2019, 125000),
('Lexus', 'LC 500', 2017, 98000),
('Jaguar', 'F-Type R', 2014, 105000),
('Porsche', '911 Turbo S', 2005, 230000),
('Tesla', 'Model X Plaid', 2021, 135000),
('Maserati', 'MC20', 2020, 210000),
('Bentley', 'Continental GT', 2018, 240000),
('Ferrari', 'Purosangue', 2024, 450000),
('Ferrari', 'SF90 Stradale', 2019, 520000),
('Aston Martin', 'Vantage', 2018, 150000),
('McLaren', '720S', 2017, 300000),
('Lamborghini', 'Aventador Ultimae', 2022, 500000),
('Bugatti', 'Mistral', 2022, 3500000);
select * from stock;
select * from stock where company="Ferrari";
select * from stock where price>2500000;
select * from stock where price>50000 and year=2024;
select * from stock order by year asc;
select * from stock order by price desc;
select * from stock order by price asc limit 5;
select distinct year from stock; 
select * from stock where company="Ferrari" order by price asc limit 3;
select * from stock where company like "F%" or company like "%s";
select * from stock where company in ("Ferrari", "Mercedes", "Audi");
update stock set price=110000 where company="BMW" and model="i7";
delete from stock where company="BMW" and model="i7";
update stock set price=3400000 where company="Bugatti" and model="Mistral";
select count(*) as total from stock;
select avg(price) from stock;
select sum(price) from stock;
select max(price) from stock;
select min(price) from stock;
select count(*) as total, avg(year) as avg_year from stock;
select sum(price) as total_price, avg(price) as avg_price from stock where company="BMW";
select company, count(*) from stock group by company;
select year, count(*) from stock group by year;
select company, count(*) as total_cars, sum(price) as total_cost, avg(price) as avg_cost from stock group by company;
select year, count(*) as total_cars, max(price) as most_exp from stock group by year;
select company, count(*) as total_cars, max(price) as most_exp from stock group by company having total_cars>2;
