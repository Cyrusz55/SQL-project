--CTE common table expression temporary result set that you can reference within a select, update, insert or delete statement
--Types of CTEs non-recursuve, recursive
--non recursive

set search_path to public;
select * from employees;
select * from departments;
select * from projects;

--all empoyees with salary above 4500 using CTE
with  high_earners as (select * from employees where salary > 45000)
select name, salary from high_earners;

--write a CTE to join employees with department names

with employee_dept as (select employees.name, departments.department_name
from employees 
left join departments on employees.department_id=departments.department_id)
select * from employee_dept;

--write a CTE to show project swith assigned employee names
with employee_project as (select employees.name, projects.project_name, employees.employee_id
from employees left join projects on employees.employee_id=projects.employee_id)
select name, project_name from employee_project;

--write a CTE that return employees that are not assigned to any project
with employee_project as (select employees.name, projects.project_name, employees.employee_id
from employees left join projects on employees.employee_id=projects.employee_id
where project_name is null)
select name, project_name from employee_project;

--write a CTE that lists all departments with no employees assigned
with dept_employee as (select departments.department_name, employees.name 
from departments left join employees on employees.department_id=departments.department_id 
where name is null)
select department_name, name from dept_employee;

--write a CTE to return the number of employees assigned to each department
with employee_count as(select department_id, count(*) as total_count
from employees 
where department_id is not null
group by department_id)
select departments.department_name, total_count from employee_count 
join departments on employee_count.department_id=departments.department_id;
--write a CTE to find the highest paid employee in each department

with highest_paid as (select employee_id, name, department_id, salary, rank()
over (partition by department_id order by salary desc) as employee_rank
from employees  where department_id is not null)
select departments.department_name, name, salary from highest_paid 
join departments on highest_paid.department_id=departments.department_id
where employee_rank= 1;


--recursive CTE reffers to itself for useful hierarchies
--show all employees under Alice

with recursive employee_chain as (select employee_id, name, manager_id
from employees 
where manager_id=1
union
select employees.employee_id, employees.name, employees.manager_id
from employees 
inner join employee_chain on employees.manager_id=employee_chain.employee_id)
select * from employee_chain;

insert into employees(name, department_id, manager_id, salary) values
('Faith', 1, 2, 45000);

--write a query to show all employees under diana

--stored procedures

--it is a saved set of sql statements that lives in the database and you can run it when needed by calling it
--can update, delete , insert data into tables

--stored procedure to add a new employee

create or replace procedure add_employee
(emp_name varchar,
dept_id int, 
mng_id int,
emp_salary numeric)
language plpgsql
as $$
begin insert into employees(name, department_id, manager_id, salary)
values (emp_name, dept_id, mng_id, emp_salary);
end;
$$;

--calling the procedure
call add_employee('Cyrus', 2, 2, 68000);

select * from employees;

call add_employee('Ruth', 3, 3, 40000);

--procedure for increasing salary by department.

create or replace procedure increase_salary
(dept_id int,
percent numeric)
language plpgsql
as $$
begin update employees set salary=(salary*percent/100)+ salary
where department_id=dept_id;
end;
$$;

DROP PROCEDURE increase_salary(integer,numeric);

select * from departments;

call increase_salary(2, 10);

call increase_salary(3, 33);

--write a stored procedure to assign projects to an employee
--write a stored procedure to delete employees below a salary threshold


