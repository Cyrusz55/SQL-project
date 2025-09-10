create schema luxsql;
set search_path to luxsql;

CREATE TABLE customers ( 
customer_id SERIAL PRIMARY KEY, 
first_name VARCHAR(50) NOT NULL, 
last_name VARCHAR(50) NOT NULL, 
email VARCHAR(100) UNIQUE NOT NULL, 
phone_number CHAR(13) 
);

select * from customers;

insert into customers(first_name, last_name, email, phone_number)
values('John', 'Doe', 'john.doe@example.com', '+254712345678'),
('Jane', 'Smith', 'jane.smith@example.com', '+254798765432'), 
('Paul', 'Otieno', 'paul.otieno@example.com', '+254701234567'),
('Mary', 'Okello', 'mary.okello@example.com', '+254711223344');


CREATE TABLE books ( 
book_id SERIAL PRIMARY KEY, 
title VARCHAR(150) NOT NULL, 
author VARCHAR(100), 
price NUMERIC(8, 2) NOT NULL, 
published_date DATE 
); 

INSERT INTO books (title, author, price, published_date) 
VALUES   
('Understanding SQL', 'David Kimani', 1500.00, '2023-01-15'), 
('Advanced PostgreSQL', 'Grace Achieng', 2500.00, '2023-02-20'), 
('Learning Python', 'James Mwangi', 3000.00, '2022-11-10'), 
('Data Analytics Basics', 'Susan Njeri', 2200.00, '2023-03-05');

CREATE TABLE orders ( 
order_id SERIAL PRIMARY KEY, 
customer_id INT REFERENCES customers(customer_id), 
book_id INT REFERENCES books(book_id), 
order_date DATE DEFAULT CURRENT_DATE 
); 

INSERT INTO orders (customer_id, book_id, order_date) 
VALUES 
(1, 3, '2023-04-01'), 
(2, 1, '2023-04-02'), 
(3, 2, '2023-04-03'), 
(4, 4, '2023-04-04'), 
(1, 2, '2023-04-05'); 


select * from customers;

select * from books;

select * from orders;

--sum() adds up the values in a column
--Q4 what is the total price for all books
select sum(price) from books;
--Q5 what is the total price of all books authored by susan
select sum(price) as total_price_by_john from books where author = 'Susan Njeri';
--Q6 How many books were published in 2023
select COUNT(book_id) as Book_published_2023 
from books 
where published_date between '2023-01-01' and '2023-12-31';

--find the average price of books
select avg(price) from books;
--find the average price of books published in 2023

select avg(price) as avg_price_for_books 
from books
where published_date between '2023-01-01'
and '2023-12-30';

--max() finds the highest value un a column
--Q9 when was the latest book published
select Max(published_date) as latest_book_published from books;
--Q10 When 
select MAX(order_date) as last_order_made from orders;

--min()
--Q11 how much is the cheapest book
select min(price) as cheapest_book from books;
--Q12 when was the first book published
select MIN(published_date) as first_book_published from books;

--operators
--1. comparison operators compare values using the where clause
-- equals to -> finds a specific value

--Q find all books written by susan Njeri and James Mwangi

select * from books where author = 'Susan Njeri' or author = 'James Mwangi';

--Books writer by David Kimani

select count(book_id) from books where author = 'David Kimani';

--not equal to
--Q calculate the books costing greater than or equal to 2500;
--Which books were published after january 1st 2023
--which books cost between 2500 and 3000
--show the books whose price is greater than or equal to 2500

--like Used for pattern matching in column 
--list customers whose first name starts with J
select * from customers where first_name like 'J%';

--list customers whose first_name have letter A
select * from customers where first_name like '%J%';

select * from books where price < 2000 and author = 'Susan Njeri';

--droping tables
drop table customers CASCADE;


select * from books;

select title, price, price -100 as new_reduced_price from books;

--double the book prices
select title, price, price*2 as double_prices from books;

--division

--slash the prices by 50%
select title, price, price/2 as slashed_prices from books;

--modulus

select * from orders;

select order_id, book_id, book_id %3 as remainder from orders;

select title, price, price %2 as remainder from books;

select  5%3;

--set operators;
--Union(removes duplicates), Unionall(keeps duplicates)...
select first_name as name from customers
union
select author as name from books;

select * from customers;
select * from books;


--intersect
select first_name as name from customers 
intersect
select author as name from books;

--except() finding difference between two tables
select first_name as name from customers
except
select author as name from books;


select * from customers;
alter table customers add column city varchar(50);
update customers 
set city = case customer_id
	when 1 then 'Nairobi'
	when 2 then 'Kisumu'
	when 3 then 'Naivasha'
	when 4 then 'Kismayu'
	else City
end;

--how many customers are from Kisumu and their firxt name is Mary
select * from customers where city = 'Kisumu' or first_name = 'John';

--

select * from orders;
 
alter table customers
drop column city;
select * from customers;
