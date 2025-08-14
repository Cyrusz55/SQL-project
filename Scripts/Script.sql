create schema evening;

set search_path to evening;

create table customers(
customer_id SERIAL primary key,
first_name VARCHAR(50) not null,
last_name VARCHAR(50) not null,
email VARCHAR(50) unique not null,
phone_number CHAR(13)
);

select * from customers;

--entering records
insert into customers (customer_id, first_name, last_name, email, phone_number) values(2, 'Cyruszz', 'Ndngu', 'cyran@gmail.com', '+254795036649');

--deleting records
delete from customers;

select * from customers;

insert into customers (customer_id, first_name, last_name, email, phone_number) values(2, 'Cyruszz', 'Ndngu', 'cyran@gmail.com', '+254795036649');

select * from customers;

--add a new column
alter table customers add column city varchar(100);
select * from customers;

select first_name from customers;

select * from  customers;

alter table customers add column quantity int default 1;

select * from customers;
update customers set city = 'nairobi' where customer_id=2;
update customers set city = 'eldoret' where customer_id=3;

select * from customers;

insert into customers (customer_id, first_name, last_name, email, phone_number) values(1, 'Cyrusiz', 'Ndngu', 'cyra0n@gmail.com', '+254795036649');


--update multiple rows

update customers 
set city = case customer_id
	when 2 then 'kitui'
	when 1 then 'sotik' else city
	
end;

select * from customers;


update customers
set quantity = case customer_id
	when 2 then 10
	when 1 then 3
	else quantity
end;

select * from customers;


--delete a column
alter table customers drop column city;

alter table customers add column city varchar(100);

select * from customers;

--insert multiple records
insert into customers (first_name, last_name, email, phone_number, quantity, city)
values('wick', 'Bosire', 'wick@gmail.com', +254795635549, 1, 'machakos'),
('Maureen', 'Mukami', 'maumumo@gmail.com', +244794338882, 1, 'Nakuru');
select * from customers;


select * from customers;


--drop a table (deleting the entire table)
--drop table customers;

--renaming tables
alter table customers rename to clients;
select * from clients;

alter table clients rename to customers;
select * from customers;

--rename a column
alter table customers rename column phone_number to contact_number;

alter table customers rename column city to town;

select * from customers;

--modifying  columns datatype 
alter table customers alter column quantity type decimal(4, 2);

update customers  set quantity=90.5 where customer_id=6;


--assignment learn how to drop the default value

alter table customers alter column email drop not null;








