create database day1;
use day1;
create table departments (deptid int primary key,deptname varchar(50));
insert into departments (deptid, deptname) values(1, 'hr'),(2, 'it'),(3, 'sales');

select*from departments;

create table employees (empid int primary key,
    empname varchar(50),
    deptid int,
    salary int,
    hiredate date,
    foreign key (deptid) references departments(deptid)
);
insert into employees (empid, empname, deptid, salary, hiredate) values
(101, 'john', 1, 25000, '2018-02-12'),
(102, 'alice', 3, 60000, '2017-09-20'),
(103, 'bob', 1, 55000, '2020-05-05'),
(104, 'carol', 2, 45000, '2019-07-10');
select*from employees;


/*display all records from the employee table*/
select * from employees;
/* display only empname and salary of all employees*/
select empname, salary from employees;
/*find all employees who belong to it department*/
SELECT * from employees JOIN departments ON employees.deptid = departments.deptid WHERE departments.deptname='it';
/*list employees whose salary greater than 50000*/
select * from employees where salary>50000;
/*find employees hired before 2020-01-01*/
select * from employees where hiredate < '2020-01-01';
/* display employees in desc order of salary*/
select * from employees order by salary desc;
/* counnt total number of employees*/
select count(*) from employees;
/* find average salary from employees*/
select avg(salary) from employees;
/* find the maximum salary in each department*/
select deptid, max(salary) as maxsalary from employees group by deptid;
/*Find departments having more than 1 employee*/
select deptid from employees group by deptid having count(*) > 1;