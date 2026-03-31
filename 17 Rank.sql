create database restaurants;
use restaurants;

SELECT * FROM restaurants.restaurant;

-- 1. Rank every restaurant from most expensive to least expensive
select *, rank() over(order by cost desc) as "rank" from restaurant;

-- 2. Rank every restaurant from most visited to least visited
select *, rank() over(order by rating_count desc) as "rank" from restaurant;

-- 3. Rank every restaurant from most expensive to least expensive as per their city
select *, rank() over(partition by city order by cost desc) as "rank" from restaurant;

-- 4. Dense-rank every restaurant from most expensive to least expensive as per their city
select *, dense_rank() over(partition by city order by cost desc) as "Rank" from restaurant;

-- 5. Row-number every restaurant from most expensive to least expensive as per their city
select *, row_number() over(partition by city order by cost desc) as "Rank" from restaurant;

-- 6. Rank every restaurant from most expensive to least expensive as per their city along with its city [Adilabad - 1, Adilabad - 2]
select *, row_number() over(partition by city order by cost desc) as "Rank" from restaurant;

-- 7. Find top 5 restaurants of every city as per their revenue
select * from (select *, row_number()over(partition by city order by cost* rating_count) as "Rank",cost* rating_count as "revenue" from restaurant)t where t.Rank < 6;

-- 8. Find top 5 restaurants of every cuisine as per their revenue
select * from (select * ,row_number() over(partition by cuisine order by cost * rating_count)  as "Rank" from restaurant)t where t.Rank < 6;


