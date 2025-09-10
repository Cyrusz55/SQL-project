set search_path to evening;

create table employees (
	employee_id SERIAL primary key,
	name VARCHAR(100) not null,
	department_id INT,
	manager_id INT,
	salary numeric(8, 2)
);

insert into employees(name, department_id, manager_id, salary) values
('Alice', 1, null, 50000),
('Bob', 2, 1, 45000),
('Charlie', 1, 1, 47000),
('Diana', 3, null, 60000),
('Eve', null, null, 40000);

select * from employees;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);

INSERT INTO departments (department_id, department_name) VALUES
(1, 'Engineering'),
(2, 'Sales'),
(3, 'Marketing'),
(4, 'Finance');


select * from departments;

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100),
    employee_id INT
);

INSERT INTO projects (project_name, employee_id) VALUES
('Redesign Website', 1),
('Customer Survey', 2),
('Market Analysis', NULL),
('Mobile App Dev', 3),
('Budget Planning', NULL);

select * from projects;

--inner joins - matching values from each table
--employees assigned to real departments

select employees.name, departments.department_name
from employees
inner join departments on employees.department_id = departments.department_id;

--projects assigned to different employees
select employees.name, projects.project_name
from employees
inner join projects on employees.employee_id = projects.employee_id;


--left join-return all values of the left table and matching values from the right tabke
--all employees and their assigned projects

select employees.name, projects.project_name
from employees
left join projects on employees.employee_id = projects.employee_id;

--all customers and title of books they've ordered
select * from customers;
select * from orders;
select * from books;

select customers.first_name, customers.last_name, books.title
from customers 
left join orders on customers.customer_id = orders.customer_id
left join books on orders.book_id = books.book_id;

--junction table links table with no common column

alter table orders 
add column quantity int;

update orders set quantity = case order_id
	when 17 then 2
	when 18 then 1
	when 19 then 3
	when 20 then 5
	when 21 then 4
	else quantity
end;
-- group by
--display all customers and the total quantity of books they've ordered
select customers.first_name, customers.last_name, sum(orders.quantity) as total_quantity
from customers
left join orders on customers.customer_id = orders.customer_id
group by customers.first_Name, customers.last_name;


--rignt join
--projects with or without assigned employees
 
select projects.project_name, employees.name
from projects
right join employees on projects.employee_id = employees.employee_id;

--all projects assigned to employees even unassiged projects
select projects.project_name, employees.name
from employees
right join projects on projects.employee_id = employees.employee_id;

--full outer join ccombining both tables with or without common values
--combining employees table with department table

select employees.name, departments.department_name
from employees
full outer join departments on employees.department_id = departments.department_id;


--window functions
--window functions return value of each row based on the current number
--row number, number rows in an ordered result
--Assign a row number for each employee ordered by salary

select employee_id, name, salary, row_number()over(order by salary desc ) as sal_rank 
from employees;

--Rank, assigns rank to each row

select * from employees;
insert into employees(name, department_id, manager_id, salary)
values('henry', 1, 2, 47000);

--Ranking employees by salary
select name, salary, rank()over(order by salary desc)as sal_rabk_desc
from employees;

--Dense_rank is similat ro ranks but does not skip ranks
select name, salary, dense_rank()over(order by salary desc) as slary_dense_rank
from employees;

--use dense rank to rank books by price
select  * from books;
select title, price, dense_rank()over(order by price desc) as books_price_dense_rank
from books;

--lead-return the value of the next row in the result set
--use lead to show the next employees salary
select name, salary, lead(salary) over(order by salary desc) as next_salary
from employees;

--use lead to shoe the next books price
select * from books;
select title, price, lead(price)over(order by price desc) as next_price
from books;
--lag-returnd the value of the previous row in the result set
select name, salary, lag(salary) over( order by salary desc) as previous_salary
from employees;

--use lag to shoew the price of one book
select title, price, lag(price)over(order by price asc)as previous_price
from books;

--ntile - assigns a ucket number to each row starting from 1
--divide your data into equal parts
--split employees into 3 income brackets

select * from employees;

select name, salary, ntile(3)over(order by salary asc) as sal_group
from employees;

select * from books;

delete from books
where book_id  in (5,6,7,8, 9, 10, 11, 12);


--partition by divides the data set into partitions/groups based on 1 or more columns.
--each group of rows is processed independently by the window function
--rank employees within each department by salary
select * from employees;
select name, department_id, salary, rank()over(partition by department_id order by salary desc)
as department_rank
from employees;

--use partition by to calculate totals for each department
select department_id, salary, SUM(salary)over(partition by department_id order by salary desc)
as sum_salary
from employees;

--Assign row numbers to employees ordered by their salary
select name, salary, row_number()over(order by salary desc) as sal_desc
from employees;

--list departments and the highest salary in each department using rank and partition by()
select department_id, salary, MAX(salary)over(partition by department_id order by salary desc)
as max_deptsar
from employees;

--the correct way
select  department_id, name, salary
from(select employee_id, department_id, name, salary,
rank()over(partition by department_id order by salary desc)as department_rank from employees)
as ranked
where department_rank = 1;

--sub query-a query nested within an query
--select, from , where co-related subqueries
--select subqueries

select * from customers;
select * from orders;
select * from books;

--slow customers names and the total number of orders they make
select first_name, last_name,
(select COUNT(*) from orders
where orders.customer_id = customers.customer_id) as total_orders
from customers;

--show book names and the highest price in the books table
select title, price from books order by price desc limit 1;

select title,price
from books 
where price = 
(select MAX(price)
from books) limit 1;

--show customer name and the total quantity of orders they made

select first_name, last_name,
(select SUM(quantity) from orders 
where orders.customer_id = customers.customer_id) as sum_orders
from customers;

--trace the orders for multiple customers
select customers.first_name, customers.last_name, order_date,customers.customer_id, orders.order_id, 
row_number()
over(order by order_date) as row_number
from orders 
join customers on customers.customer_id = orders.customer_id;

select * from employees;

--sub-query * from used when you want to create a temporary or derived table when outer query can reference.
--list total orders from a subquery

select customers.first_name, customers.last_name, total_orders, customers.customer_id
from customers, (select customer_id, count(*) as total_orders from orders
group by customer_id) as customers_orders where customers.customer_id=customers_orders.customer_id;

--calculate the average book price from a sub query
select * 
from(select avg(price) as average_price from books) as average_data;

--list total customers with the total quantity of orders

select customers.first_name, customers.last_name, total_quantity
from customers, (select customer_id, sum(quantity) as total_quantity from orders
group by customer_id)
as total_books_qty
where customers.customer_id = total_books_qty.customer_id;

--list total columns with total quantity of orders using join
select customers.first_name, customers.last_name, total_quantity
from(select customer_id, sum(quantity) as total_quantity from orders
group by customer_id) as total_books_qty
join customers on customers.customer_id = total_books_qty.customer_id;

--list total orders from a subquery in the join way
select customers.first_name, customers.last_name, total_orders, customers.customer_id
from(select customer_id, count(*) as total_orders from orders
group by customer_id) as customers_orders 
join customers on customers.customer_id=customers_orders.customer_id;


-- sub queries **where used when you are filtering rows based on results of another query
--list books with prices higher than the average prices using a subquery

select title, price from books 
group by title, price
having price > avg(price);

select title, price from books
where price>(select avg(price) from books);


--list customers who have placed atleast one order

select customers.first_name, customers.last_name, customer_id
from customers
where customer_id in (select distinct customer_id from orders);

--list orders with quantities greater than the total number of orders placed by customer id 2
select customers.first_name, customers.last_name, customer_id
from customers
where order_id>(select count(quantity) from orders group by customer_id)

-- correct
select order_id, quantity from orders
where quantity>(select count(*) from orders where customer_id = 2); 

--co-rellated sub query depends on the outer querry for its values
--list customers who have placed more than one order

select customers.first_name, customers.last_name, customers.customer_id from customers
where (select count(*) from orders where orders.customer_id = customers.customer_id) > 1;

--list customers who have placed more orders than customer id 2
select customers.first_name, customers.last_name, customers.customer_id from customers
where (select count(*) from orders where orders.customer_id = customers.customer_id) = (select count(*) from orders where orders.customer_id = 3);

