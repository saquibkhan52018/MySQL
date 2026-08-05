create database luqman;
use luqman;
CREATE TABLE employees (
    emp_id INT,
    name VARCHAR(50),
    department VARCHAR(30),
    city VARCHAR(30),
    age INT,
    salary INT
);

INSERT INTO employees VALUES
(1,'Affan','IT','Mumbai',22,30000),
(2,'Ali','HR','Delhi',25,35000),
(3,'Sara','IT','Mumbai',24,45000),
(4,'Zoya','Sales','Pune',23,28000),
(5,'Ahmed','HR','Delhi',26,40000),
(6,'Aman','IT','Lucknow',21,32000),
(7,'Neha','Sales','Mumbai',27,38000),
(8,'Riya','Finance','Pune',24,42000),
(9,'Kabir','IT','Delhi',28,50000),
(10,'Arjun','Finance','Mumbai',25,47000);

select * from employees;

select * from employees order by salary desc limit 5;
select count(*) from employees;
select min(salary) from employees;
select max(salary) from employees;
select name , city from employees;
select age , salary from employees;
select * from employees where salary >40000;
select * from employees where salary <40000;
select * from employees order by salary desc;
select * from employees order by salary asc;
select * from employees where city ='mumbai';
select * from employees where city ='mumbai' and age >24;
select * from employees where city ='mumbai' or age >28;
select * from employees where city ='mumbai' and department ='finance';

-- 2nd Day Practice 02/08/2026

select distinct department from employees;
select * from employees where salary between 30000 and 45000;
select * from employees where salary between 30000 and 40000;
select * from employees where name like '%A';
select * from employees where name like 'A%';
select department , count(*) from employees group by department;
select city , count(*) from employees group by city;
select name , count(*) from employees group by name;
select city , avg(salary) from employees group by city;
select city , sum(salary) from employees group by city;
select department , count(*) from employees group by department having count(*) >2;
select city , count(*) from employees group by city having count(*) >2;
select department , avg(salary) from employees group by department having avg(salary)>40000;
select department , avg(salary) from employees group by department order by avg(salary) desc;
select department , max(salary) from employees group by department order by max(salary) desc;
select department , min(salary) from employees group by department order by min(salary) desc;
select department , max(salary) from employees group by department order by max(salary) asc;
select department , min(salary) from employees group by department order by min(salary) asc;
select city , avg(salary) from employees group by city order by avg(salary) asc;
select city , avg(salary) from employees group by city order by avg(salary) desc;
select city , max(salary) from employees group by city order by max(salary) asc;
select city , min(salary) from employees group by city order by min(salary) desc;
select * from employees where department ='IT' order by salary desc;
select * from employees where department ='finance' order by salary asc;
select * from employees where department ='HR' order by salary asc;
select * from employees where city ='mumbai' order by salary desc;
select * from employees where city ='Delhi' order by salary desc;
select * from employees where city ='Pune' order by salary desc;
select * from employees where city ='Lucknow' order by salary desc;

select * from employees;

select * from employees;
select name , salary from employees;
select * from employees where department ='IT';
select * from employees where salary >40000;
select * from employees where city ='mumbai';
select distinct name from  employees;
select * from employees where salary between 30000 and 45000; 
select * from employees where name like 'A%';
select * from employees where name like '%A';
select department , count(*) from employees group by department;
select city , count(*) from employees group by city;
select city , avg(salary) from employees group by city order by avg(salary);
select city , max(salary) from employees group by city order by max(salary);
select department , count(*) from employees group by department having count(*)<4;

select * from employees;
select city , avg(salary) from employees group by city  order by avg(salary) desc;
select city , avg(salary) from employees group by city having avg(salary)>40000;