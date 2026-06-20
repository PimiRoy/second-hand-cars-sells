show databases;
use cars;

-- Read Cars--
select * from car_dekho;

-- Total Cars --
select count(*) from car_dekho;

-- How many cars available in 2023? --
select count(*) from car_dekho
 where year=2023;


-- How many cars is available in 2020,2021,2022? --
select year,count(*) from car_dekho
where year in (2020,2021,2022)
group by year;

--  the total of all cars by year --
select year,count(*) 
 from car_dekho
 group by year;

-- How many diesel cars will there be in 2020? --
select fuel,count(*) 
 from car_dekho 
 where year=2020 and fuel='Diesel';

-- How many petrol cars will there be in 2020? --
select fuel,count(*) 
 from car_dekho 
 where year=2020 and fuel='Petrol';

 -- All the fuel cars (petrol, diesel, and CNG) come by all year. --
select year,count(*) from car_dekho where fuel='Petrol' group by year;
select year,count(*) from car_dekho where fuel='Diesel' group by year;
select year,count(*) from car_dekho where fuel='CNG' group by year;

--  which year had more than 100 cars? --
select year, count(*)
 from car_dekho 
 group by year
 having count(*)>100;
 
 -- All cars count details between 2015 and 2023? --
 select count(*) from car_dekho 
 where year between 2015 and 2023;
 
 --  All cars details between 2015 to 2023 --
 select * from car_dekho 
 where year between 2015 and 2023;
 
-- Total sell by year --
select year, sum(selling_price)
 from car_dekho 
 group by year;

-- Highest selling year --
select year, sum(selling_price) as Total_sell
 from car_dekho 
 group by year
 order by 2 desc;
 
 -- Average km --
 select avg(km_driven)
 from car_dekho;

-- Type of cars --
select distinct(fuel)
from car_dekho;

-- Which type of transmission is high --
select  transmission,count(transmission) as Total
 from car_dekho 
 group by 1
 order by 1 desc;

-- Which type of seller  is low --
select 
 seller_type as seller,count(seller_type)
 from car_dekho 
 group by 1
 order by 2 ;
 
 -- Type of owner percentage --
 select owner,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM car_dekho), 2) AS percentage
  from car_dekho 
  group by owner 
  order by 2 desc;

-- Top 5 Most Expensive Cars --
SELECT name,
       selling_price
FROM car_dekho
ORDER BY selling_price DESC
LIMIT 5;

-- Most Popular Car Brands --
SELECT name,
       COUNT(*) AS total_cars
FROM car_dekho
GROUP BY name
ORDER BY total_cars DESC
LIMIT 10;

-- Revenue Analysis --
SELECT fuel,
       SUM(selling_price) AS total_revenue
FROM car_dekho
GROUP BY fuel
ORDER BY total_revenue DESC;





