--26th june 2025
set search_path to evening;
select * from customers;
--aggregate functions
--count(counts the number of rows in a particular table)
--select count(*)/count(column name) from table name
--Q1 How many customers are there
select COUNT(customers) as total_customers from customers;

--Q2 Count the total number of phone_numbers
--Q3 Count the number of cities

select count(phone_number) as tellephones from customers;
select count(city) as cities from customers;

