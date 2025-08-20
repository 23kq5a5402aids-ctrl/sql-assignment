create database day2;
use day2;
create table departments (
    deptid int primary key,
    deptname varchar(10)
);
insert into departments
values (1, 'hr'), (2, 'it'), (3, 'sales');
select * from departments;


create table employees (
    empid int primary key,
    empname varchar(10),
    deptid int,
    salary int,
    hiredate date,
    foreign key (deptid) references departments(deptid)
);


insert into employees values 
  (101, 'john', 1, 50000, '2018-02-12'),
  (102, 'alice', 2, 60000, '2019-07-10'),
  (103, 'bob', 1, 55000, '2020-05-05'),
  (104, 'carol', 3, 45000, '2017-09-20');
  
  select*from employees;
  
  
  
  /* display employees whose names start with 'a' */
  select empname from employees where empname like 'a%';
  /* find employees whose salary is between 45000 and 60000 */
  select * from employees where salary between 45000 and 60000;
  /* find number of employees in each dept */
  select deptname, count(*) as employee_count from departments join employees using(deptid) group by deptname;