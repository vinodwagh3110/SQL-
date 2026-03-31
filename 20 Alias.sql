--                              Alias means giving a temporary name to a column or table.

-- Select all columns from the 'restaurants' table with alias 'r'
select t.* from restaurant t ;

-- Select the city and the average cost of restaurants in each city using table aliases and aggregate functions
select t.city, avg(t.cost) as "Avg_Cost_Per_City" from restaurant t group by city;

-- Select restaurants that have a higher rating than the average rating of all restaurants in the same city using self-referencing query with table aliases
select * from restaurant where rating > (select avg(rating) from restaurant);