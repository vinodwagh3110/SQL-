use restaurants;
SELECT * FROM restaurant;

drop table if exists rest_1, rest_2;

-- 1. Finding the restaurant_id from the link
select * , substring_index(link ,'-',-1 ) as Link_id from restaurant;

-- 2. Updating the restaurant_id in the original table
 create table rest_1 as (
			select * , substring_index(link ,'-',-1 ) as Link_id from restaurant
            ) ;

-- 3. Clean the name column and update it on the table
update restaurant 
set name = trim(lower(name));

SELECT * FROM restaurant;
-- 4. Clean the city &  cuisine column and update it on the table
update restaurant 
set city = trim(lower(city)),
	cuisine = trim(lower(cuisine));

SELECT * FROM restaurant;
-- 5. Remove the odd cuisines from the table
create table rest_2 as (	
	select * from restaurant where cuisine not in ('combo','na','discount offer from garden cafe express kankurgachi', 
										'svanidhi street food vendor','tex-mex',
										'special discount from (hotel swagath)',
										'free delivery ! limited stocks!'));
                                        

select count(*) from rest_2;
SELECT count(*) FROM restaurant;

-- cheak null values 
select * from restaurant where id is null or name is null or city is null or rating is null or rating_count is null or cuisine is null or cost is null or link is null ;  
