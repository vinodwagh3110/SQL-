 use dataset;

select * from messy_indian_dataset;

-- Finding only unique rows
select distinct * from messy_indian_dataset;

-- Finding unique values based on ID
select id from messy_indian_dataset  group by id order by id ; 
-- 
select distinct id ,name ,age,gender,  email,phone_number, city,state,purchase_amount, purchase_date from messy_indian_dataset;

-- Finding unique values based on name
select name from messy_indian_dataset group by name ;

select distinct name from messy_indian_dataset ;

-- Finding unique values based on id using rank
select * from (
			select *, row_number() over(partition by id order by id ) as "Rank" from messy_indian_dataset) t
            where t.Rank = 1;


-- Finding unique values based on multiple columns | Rajesh Patel & Patil
select * from (
			select *, row_number() over(partition by id,name order by id ) as "Rank" from messy_indian_dataset) t
            where t.Rank = 1;

