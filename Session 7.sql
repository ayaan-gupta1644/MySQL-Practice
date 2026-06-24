use car_project;

select c.Company, c.Car_Name, c.Selling_Price from car_sales c
where c.Selling_Price = (
    select max(Selling_Price)
    from car_sales
    where Company = c.Company
)
order by c.Selling_Price desc;

select c.Company, c.Car_Name, c.Selling_Price from car_sales c
where c.Selling_Price > (
    select avg(Selling_Price)
    from car_sales
    where Company = c.Company
)
order by c.Company, c.Selling_Price desc;

select Company, avg(Selling_Price) as Avg_Price from car_sales
group by Company order by Avg_Price desc limit 1;

select c.Company, c.Car_Name, c.Engine_CC from car_sales c
where c.Engine_CC > (
    select avg(Engine_CC)
    from car_sales
    where Company = c.Company
)
order by c.Company, c.Engine_CC desc;

select c.Car_Name, c.Company, i.Country, c.Selling_Price from car_sales c
inner join company_info i on c.Company = i.Company
where i.Country = 'japan';

create view luxury_cars as
select Car_Name, Company, Year, Selling_Price, Fuel_Type, Engine_CC from car_sales
where Selling_Price > 8000000;
select * from luxury_cars;

select ci.Company, ci.Country from company_info ci
left join car_sales cs on ci.Company = cs.Company
where cs.Company is null;

create view toyota_honda_cars as
select Car_Name, Company, Year, Selling_Price, Fuel_Type, Transmission from car_sales
where Company in ('Toyota', 'Honda');
select * from toyota_honda_cars;

select company, count(*) as total_cars from car_sales
group by company having count(*)>2;	

select * from car_sales order by Selling_price desc limit 5;