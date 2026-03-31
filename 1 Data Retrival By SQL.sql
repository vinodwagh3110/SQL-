
use employees;
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    department VARCHAR(50)
);

INSERT INTO Employees (employee_id, name, age, department) VALUES
(1, 'John', 35, 'Sales'),
(2, 'Alice', 28, 'Marketing'),
(3, 'Bob', 40, 'HR'),
(4, 'Sarah', 33, 'Finance'),
(5, 'Michael', 25, 'Operations'),
(6, 'Emily', 29, 'Sales'),
(7, 'David', 42, 'HR'),
(8, 'Jessica', 31, 'Marketing'),
(9, 'Richard', 37, NULL),
(10, 'Michelle', 26, 'Finance'),
(11, 'Daniel', 34, 'Operations'),
(12, 'Laura', 38, 'Sales'),
(13, 'Mark', 27, NULL),
(14, 'Jennifer', 32, 'Marketing'),
(15, 'Andrew', 39, 'HR'),
(16, 'Elizabeth', 24, 'Finance'),
(17, 'Matthew', 30, 'Operations'),
(18, 'Samantha', 36, 'Sales'),
(19, 'Christopher', NULL, 'Marketing');

-- Select Command
use employees;

select * from Employees;

select * from employees.Employees;

select age,name from Employees;

select name as employee_name, age as employee_age from Employees;

-- Where clause

use employees;
select * from Employees;

-- Employees with age more than 30
select * from Employees where age > 30;

-- Employees with age more than 30 from sales
select * from Employees where age > 30 and department = 'sales';

-- Employees with age in range 30 - 40 years
select * from Employees where age >= 30 and age <= 40;
select * from Employees where age between 30 and 40;

 -- Employees from Sales or Marketing
 select * from Employees where department = 'Marketing' or department = 'Sales';
 
 -- Searching for name starting with Jo
 select * from Employees where name like 'Jo%';
 
 -- Getting only not null data of departments
 select * from Employees where department is not null;
 
 -- Getting only not null data throught the table
 select * from Employees where department is not null and age is not null;
 
 -- Getting data using IN command
 select * from Employees where department in ('Sales','Marketing');

-- Getting data using NOT IN command 
 select * from Employees where department not in ('Sales','Marketing');
 
 -- Marketing or Sales people witha ge more than 30
 select * from Employees where (department in ('Sales','Marketing')) and age > 30;


-- Limit 
use employees;
select * from Employees;

select * from Employees limit 5;

select * from Employees limit 5 offset 10;

select * from Employees where department = 'Sales' limit 5 offset 0;
select * from Employees where department = 'Sales' limit 5;

-- Order by 
use employees;
select * from Employees;

-- Sorting the data based on age
select * from Employees order by age;
select * from Employees order by age asc;
select * from Employees order by age desc;

-- Sorting the data based on multiple columns
select * from Employees order by department asc, age asc;

-- Sorting sales data based on age
select * from Employees where department = 'sales' order by age;

-- Sorted age data of not null values
select * from Employees where age is not null order by age asc;

-- Sorted age data of not null values with limit 5
select * from Employees 
where age is not null 
order by age asc
limit 5;

-- Sorting the data based on the length fo the name
select * from Employees order by length(name);
