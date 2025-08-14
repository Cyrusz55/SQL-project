set search_path to evening;

select * from customers;

--aggregate functions
--count (it basically counta the number of rows in a particular table)
--select count(*) /  count(column name) from table name

--Q1 how many customers are there?

select COUNT(customers) as Total_customers from customers;

--Q2 count the total number of products

--Q3 count the number of cities

select COUNT(customers) as Total_number_of_products from customers;

select COUNT(town) as Total_number_of_cities from customers; 