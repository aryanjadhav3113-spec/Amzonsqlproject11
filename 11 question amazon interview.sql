create database Kagglecompany;
use Kagglecompany;
create table employees (
  emp_id int primary key,
  name varchar(100),
  salary decimal(10,2),
  manager_id int
  );
  insert into employees (emp_id,name,salary,manager_id)values
  (1,'Alice',120000,null),
  (2,'bob',451000,2),
  (3,'grow',851010,1),
  (4,'freek',2134434,1),
  (5,'yung',7461110,2),
  (6,'dave',1432554,3),
  (7,'ring',4230324,3);
  select * from employees;
  with highearners as(
  select emp_id , name ,salary
  from employees
  where salary>1249000
  )
  select * from highearners;
  with avgsalary as(
  select avg(salary) as avg_salary
  from employees
  )
  select e.emp_id,e.name,e.salary
  from employees e
  join avgsalary a
  on e.salary > a.avg_salary;
  