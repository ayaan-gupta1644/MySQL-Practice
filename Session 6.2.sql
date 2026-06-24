use car_project;
CREATE TABLE company_info(
    Company VARCHAR(50),
    Country VARCHAR(50)
);
Insert into company_info values 
('honda','japan'),
('Toyota','japan'),
('hyundai','south korea'),
('suzuki','japan'),
('kia','south korea');
SHOW DATABASES;
USE car_project;
SELECT DATABASE();
SHOW TABLES;
select*from car_sales;
desc car_sales;
select distinct Selling_price from car_sales
order by Selling_price desc
limit 1 offset 2;
select company, count(*) as total_cars
from car_sales
group by company having count(*)>2;
select	* from car_sales where engine_cc > 
(
select avg(engine_cc)
from car_sales
);
select company from car_sales group by company 
having avg(selling_price)>
(
select avg(selling_price) from car_sales);
select ci.*
from company_info ci
left join car_sales c
on ci.company = c.company
where c.company is null;
select car_name, selling_price, dense_rank() over(order by selling_price desc) as ranking from car_sales;
select company, count(*) as total from car_sales group by company having count(*)>1;
select * from car_sales order by Selling_price desc limit 5;
