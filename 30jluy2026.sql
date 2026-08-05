create	database affusql;
use affusql;

CREATE TABLE Employee (
EmployeeId INT PRIMARY KEY,
FullName VARCHAR(45) NOT NULL,
Department VARCHAR(45) NOT NULL,
Salary float NOT NULL,
Gender VARCHAR(45) NOT NULL,
Age INT NOT NULL
);
INSERT INTO Employee values
(1001,"John Doe","IT",35000,"Male",25),
(1002, 'Mary Smith', 'HR', 45000, 'Female', 27),
(1003, 'James Brown', 'Finance', 50000, 'Male', 28),
(1004, 'Mike Walker', 'Finance', 50000, 'Male', 28),
(1005, 'Linda Jones', 'HR', 75000, 'Female', 26),
(1006, 'Anurag Mohanty', 'IT', 35000, 'Male', 25),
(1007, 'Priyanka Dewangan', 'HR', 45000, 'Female', 27),
(1008, 'Sambit Mohanty', 'IT', 50000, 'Male', 28),
(1009, 'Pranaya Kumar', 'IT', 50000, 'Male', 28),
(1010, 'Hina Sharma', 'HR', 75000, 'Female', 26);


CREATE TABLE Projects (
ProjectId INT PRIMARY KEY AUTO_INCREMENT,
ProjectName VARCHAR(200) NOT NULL,
EmployeeId INT,
StartDate DATETIME,
EndDate DATETIME
);

INSERT INTO Projects VALUES
(1,'Develop Ecommerse Website from scratch', 1003, NOW(), DATE_ADD(NOW(), INTERVAL 30 DAY)),
(2,'WordPress Website for our company', 1002, NOW(), DATE_ADD(NOW(), INTERVAL 45 DAY)),
(3,'Manage our Company Servers', 1007, NOW(), DATE_ADD(NOW(), INTERVAL 45 DAY)),
(4,'Hosting account is not working', 1009, NOW(), DATE_ADD(NOW(), INTERVAL 7 DAY)),
(5,'MySQL database from my desktop application', 1010, NOW(), DATE_ADD(NOW(), INTERVAL 15 DAY)),
(6,'Develop new WordPress plugin for my business website', NULL, NOW(), DATE_ADD(NOW(),
INTERVAL 10 DAY)),
(7,'Migrate web application and database to new server', NULL, NOW(), DATE_ADD(NOW(), INTERVAL 5
DAY)),
(8,'Android Application development', 1004, NOW(), DATE_ADD(NOW(), INTERVAL 30 DAY)),
(9,'Hosting account is not working', 1001, NOW(), DATE_ADD(NOW(), INTERVAL 7 DAY)),
(10,'MySQL database from my desktop application', 1008, NOW(), DATE_ADD(NOW(), INTERVAL 15
DAY)),
(11,'Develop new WordPress plugin for my business website', NULL, NOW(), DATE_ADD(NOW(),
INTERVAL 10 DAY));

CREATE TABLE Address
(
AddressId INT PRIMARY KEY AUTO_INCREMENT,
EmployeeId INT,
Country VARCHAR(50),
State VARCHAR(50),
City VARCHAR(50)
);

INSERT INTO Address (EmployeeId, Country, State, City) Values (1001, 'India', 'Odisha', 'BBSR');
INSERT INTO Address (EmployeeId, Country, State, City) Values (1002, 'India', 'Maharashtra', 'Mumbai');
INSERT INTO Address (EmployeeId, Country, State, City) Values (1003, 'India', 'Maharashtra', 'Pune');
INSERT INTO Address (EmployeeId, Country, State, City) Values (1004, 'India', 'Odisha', 'Cuttack');
INSERT INTO Address (EmployeeId, Country, State, City) Values (1005, 'India', 'Maharashtra', 'Nagpur');
INSERT INTO Address (EmployeeId, Country, State, City) Values (1006, 'India', 'Odisha', 'Cuttack');

select * from Employee;
select * from Projects;

desc Employee;
desc Projects;
desc Address;

alter table employee add column	Location varchar(100) not null;

select * from employee;

alter table employee add serial_no int first;
alter table employee add title varchar(50) after employeeId;

alter table employee drop Location;

alter table employee drop serial_no, drop title;
alter	table employee change column Department Dept varchar(50);

alter table employee modify fullname varchar(100);

select * from emp;

alter table employee rename to emp;
truncate table projects;

INSERT INTO Projects VALUES
(1,'Develop Ecommerse Website from scratch', 1003, NOW(), DATE_ADD(NOW(), INTERVAL 30 DAY)),
(2,'WordPress Website for our company', 1002, NOW(), DATE_ADD(NOW(), INTERVAL 45 DAY)),
(3,'Manage our Company Servers', 1007, NOW(), DATE_ADD(NOW(), INTERVAL 45 DAY)),
(4,'Hosting account is not working', 1009, NOW(), DATE_ADD(NOW(), INTERVAL 7 DAY)),
(5,'MySQL database from my desktop application', 1010, NOW(), DATE_ADD(NOW(), INTERVAL 15 DAY)),
(6,'Develop new WordPress plugin for my business website', NULL, NOW(), DATE_ADD(NOW(),
INTERVAL 10 DAY)),
(7,'Migrate web application and database to new server', NULL, NOW(), DATE_ADD(NOW(), INTERVAL 5
DAY)),
(8,'Android Application development', 1004, NOW(), DATE_ADD(NOW(), INTERVAL 30 DAY)),
(9,'Hosting account is not working', 1001, NOW(), DATE_ADD(NOW(), INTERVAL 7 DAY)),
(10,'MySQL database from my desktop application', 1008, NOW(), DATE_ADD(NOW(), INTERVAL 15
DAY)),
(11,'Develop new WordPress plugin for my business website', NULL, NOW(), DATE_ADD(NOW(),
INTERVAL 10 DAY));

select * from projects;
select * from emp;

create table simple
(Id int primary key  auto_increment, remark varchar(20)
);

insert into simple_123 values
("1001 hello");


select * from simple;

select date_add(now(), interval 30 DAY );
select date_add("2026-03-15", interval 30 day );

select * from emp;

update emp set location= "thane";

alter table emp add location varchar(50);
alter table emp add title varchar(10);

update emp set title ="Mr";
update emp set title ="Mrs" where gender ="female";
update emp set salary =55000 where fullname ="Mary Smith";

select * from emp;

delete from emp where EmployeeId ="1005";
select * from emp order by fullname;
select * from emp order by fullname desc;
select * from emp order by salary desc;
select * from emp order by age desc;
select * from emp order by EmployeeId desc;
select * from emp order by EmployeeId asc;

-- use limit 

select * from emp limit 3;
select * from emp order by fullname limit 3;
select * from emp limit 3,3;
select * from emp limit 2,5;
select * from emp limit 5 offset 2;
select * from emp where EmployeeId %2=0; 
select fullname , salary , (salary*0.05) as bonus from emp;
select max(salary) from emp;
select min(salary) from emp;
select avg(salary) from emp;
select sum(salary) from emp;  
select * from emp where EmployeeId %3=1;

select * from projects;

select * from projects where EmployeeId is not null;

-- group by  --

select * from emp;

select Dept ,count(*) from emp group by Dept;
select Gender ,count(Gender) from emp group by Gender;
select Dept ,sum(salary) from emp group by Dept;
select Dept ,avg(age) from emp group by Dept;
select dept ,avg(salary) from emp group by Dept;

-- Truncate Formula -- 
 
select truncate(123.456664,-1);
select Dept , truncate(avg(Age),0) from emp group by Dept;
select Dept , truncate(avg(Age),1) from emp group by Dept;
select Dept , truncate(avg(Age),2) from emp group by Dept;
select Dept , truncate(avg(Age),-1) from emp group by Dept;

select * from emp;

-- Distinct Unique value --  

select distinct fullname from emp;
select distinct dept from emp;
select distinct dept , gender from emp;
select distinct gender,dept from emp;

-- Between formula --  

select * from emp where age not in (23,28);
select * from emp where salary between 25000 and 45000;
select * from emp where Age between 25 and 35;

-- show me all record of emp , whose age is either 25 or 28 

select * from emp where EmployeeId in (1001,1002,1005,1007);
select * from emp where age not in (25,28,30,32);

-- LIKE fullname ('A%') Operator --  

select * from emp where fullname like 'A%';
select * from emp where fullname like 'P%';
select * from emp where fullname like '%y';
select * from emp where fullname like '%I%';
select * from emp where fullname like '_A%';
select * from emp where fullname like '__I%';
select * from emp where fullname like '__u%';
select * from emp where fullname like '%n___';
select * from emp where fullname like '%n__';
select * from emp where gender like '_a%';

-- LIKE fullname ('A%') Operator -- 
select * from emp where gender  not like 'A%';

select * from emp;
select * from projects;
select * from projects where EmployeeId is null;
select * from projects where EmployeeId is not null;

select * from emp limit 5;
select dept from emp group by dept;
select dept , count(*) from emp group by dept;
select dept , avg(salary) from emp where salary  group by dept;
select dept , count(*) from emp group by dept having count(*)>2;
select dept , count(*) from emp group by dept having count(*)=2;
select Gender , sum(salary) from emp group by Gender having sum(salary)>30000;
select * from emp;

select * from address;

select state , count(*) from Address group by State;
select city ,count(*) from Address group by city having count(*);

select * from projects;
select datediff(enddate,startdate) as duration,count(*) from projects group by datediff(enddate,startdate);

select datediff(enddate,startdate) as duration,count(*) from projects group by datediff(enddate,startdate) having count(*)>=2;

select datediff(enddate,startdate) as duration,count(*) from projects where EmployeeID >1004 
group by datediff(enddate,startdate) having count(*)>=2;


















































































