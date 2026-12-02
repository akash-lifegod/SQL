/*
CREATE TABLE world (
    name VARCHAR(50) PRIMARY KEY,
    continent VARCHAR(50),
    area INT,
    population INT,
    gdp BIGINT
);
insert into world(name, continent, area, population, gdp)
values  ('Afghanistan', 'Asia', 652230, 25500100, 20343000000),
		 ('Albania', 'Europe', 28748, 2831741, 12960000000),
		 ('Algeria', 'Africa', 2381741, 37100000, 188681000000),
		 ('Andorra', 'Europe', 468, 78115, 3712000000),
		 ('Angola', 'Africa', 1246700, 20609294, 100990000000)
*/

-- 1. Write a query to retrieve all the data from the World table
-- Select * from World;

-- 2. Write a query to retrieve only the name, population, and area columns from the World table.
-- select name, population, area 
-- from world;

-- 3. Write a query to retrieve the distinct continents present in the World table
-- select distinct continent
-- from world

-- 4. Write a query to find the name, population, and area of all countries that are either:
    -- i. Bigger than or equal to 3,000,000 km² or
    -- ii.Have a population greater than or equal to 25,000,000.
/*
select name, population, area
from world
where area >= 3000000 or population >= 25000000
*/

-- Write a query to retrieve all countries in the World table that are located in the continent 'Africa'
/*
select name
from world 
where continent = 'Africa'
*/

-- Write a query to retrieve the name and population of countries that are NOT located
-- in 'Europe'.
/*
select * 
from world 
where continent != 'Europe'
*/

-- Write a query to calculate the GDP per capita (GDP/population) for each country and
-- display the name and the calculated GDP per capita.
/*
select name, gdp/population as gdp_per_capita
from world
*/

-- Write a query to update the population of 'Angola' to 21,000,000
/*
update world
set population = 21000000
where name = 'Angola';
*/

-- Write a query to delete the row for 'Andorra' from the World table.
/*
delete from world 
where name ='Andorra';
*/

-- Write a query to drop world table
-- drop table world;