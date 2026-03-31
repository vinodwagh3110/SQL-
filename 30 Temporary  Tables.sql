drop table if exists temp_restaurants;
drop table if exists temp_restaurants_sirsa;
drop table if exists temp_city_statistics;
drop table if exists temp_expensive_restaurants;
 -- Temporary table : Temporary tables exist only for the duration of a session or connection and are automatically deleted when the session ends.
 
-- Creatae your first temporary table
create temporary table if not exists temp_restaurants as (select * from restaurant);
select * from temp_restaurants;

-- Drop temporary tables if they exist
drop table if exists temp_restaurants;

-- Create a new temporary table named 'sirsa_restaurants' containing restaurants of Sirsa only
create temporary table if not exists temp_restaurants_sirsa as (select * from restaurant where city = "Sirsa");
select * from temp_restaurants_sirsa;

-- Create a new temporary table named 'city_statistics' containing aggregated statistics for each city
create temporary table if not exists temp_city_statistics as (select city,avg(rating) as "Avg_Rating", count(*) as "Number_Of_restaurant" from restaurant group by city);
select * from temp_city_statistics;

-- Create a new temporary table named 'expensive_restaurants' containing restaurants with a cost greater than 500
create temporary table if not exists temp_expensive_restaurants as (select * from restaurant where cost > 500);
select * from temp_expensive_restaurants;