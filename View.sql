
select * from restaurants;
use restaurants;
-- 1. Create the view
drop view if exists vieew ;
create view vieew as 
				(select * from restaurant);
select * from vieew;


--  Create a view of sweet dishes
drop view if exists Sweet_dishes ;
create view Sweet_dishes as 
				(select * from restaurant where cuisine in ("Biryani","Sweets") );
select * from Sweet_dishes;

-- 4. Create a view of top 100 restaurants
drop view if exists Top100 ;
create view Top100 as 
				(select * from restaurant order by rating_count desc limit 1000 );
select count(*) from Top100;

-- 5. Create a view of restaurant atleast 100 people visited
drop view if exists people ;
create view people as 
				(select * from restaurant where rating_count >= 100);
select count(*) from people;

-- 6. Create a view of top 1000 most expensive restaurants
drop view if exists expensive ;
create view expensive as 
				(select * from restaurant order by cost desc limit 1000);
select count(*) from expensive;

-- 7. Create a view for top-rated restaurants in each city
drop view if exists top_restaurant ;
create view top_restaurant as 
				select * from (select *, rating*rating_count "Rated", row_number() over(partition by city order by rating*rating_count desc ) "Rank" from restaurant )t
                where t.Rank >= 1 ;
select * from top_restaurant;
