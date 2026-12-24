--this i commet

/*
Multi
line 
commet
*/

/*
Data Type is a process which tells us which type of data a 
particular variable holds.

1.int---stores numerical value
2. char --stores textual data
3. varchar --stores textual data(with required length)
4. boolean -- true/false
5. float -- point values
6. DateTime  ---stores datetime







Data Definition Language (DDL) is a subset of
SQL commands used to define, modify, and remove the structure of database object..
## Existance.

1. CREATE:banana kissi ko
2. ALTER:updating existing data
3. DROP:deletes structure and data
4. TRUNCATE:only data but whole


DML (Data Manipulation Language) is the subset of SQL commands used to add, read, update,
and delete the actual data stored inside database tables.
## structure pai kaam karna.


1. insert-- inserting data in table
2. update
3. Delete -- it delets an indivial row
4. Select -- it retreives data from databse i,e what it contains..

*/





Create database ilsdb


drop database ilsdb

use ilsdb










*/
create table Student(
Roll_no int,
name varchar(30),
class varchar(20)
)



select * from STUDENT


alter table  student
add adress varchar(50)


alter table student
drop column adress
drop table student
use ilsdb


insert into student(roll_no,name,class)
values(1,'saqib','1st'),(2,'hussain','2nd')

update student
set class = '3rd'
where roll_no=1
select*from student

delete student
where roll_no=2

truncate table student


create table employee(
id int,
name varchar(10),
salary int,
deptname varchar(30)
)
select * from employee
drop table employee

insert into employee(id,name,salary,deptname)
values(1,'saqib',50,'education'),
(2,'hussain',40,'health'),
(3,'haji',30,'police')
select * from employee
where salary=40

select * from employee
where salary>=40
select name from employee
update employee
set name ='suhail'
where id=1

/*
create database ilsdb
drop table employee
Constraints are rules that are applied to a table
1. Primary key --unique like list or like an id,identifies each row in table
2. Not null  -- null values are not allowed
3. unique ---dont allow repeated value
4. Default ---pre defined like address comes sgr while filling google form.
5. check ---it checks the condition
6. foreig key --stablish relation between two or more tables
*/




select * from employe
create table employe
(
id int primary key,
Name varchar(30) not null,
email varchar(40) unique,
adress varchar(50) default 'sxr',
age int check(age>=18)
)
drop table employe
select * from employe


--primary key error
insert into employe(id,name,email,adress,age)
values(1,'wasiq','w@gmail','BLR',41)

--default
insert into employe(id,name,email,age)
values(2,'Ubaid','u@gmail',41)

--unique
insert into employe(id,name,email,age)
values(3,'rubaid','u@gmail',31)


insert into employe(id,name,email,adress)
values(4,'hasiq','h@gmail','BLR')

insert into employe(id,email,adress,age)
values(5,'l@gmail','BLR',41)

insert into employe(id,name,email,adress,age)
values(6,'jasiq','j@gmail',41)

insert into employe(id,name,email,adress,age)
values(8,'wasiq','k@gmail','BLR',11)


insert into employe(id,name)
values(7,'wasiq')
select * from employe

/*
clasuses
1. from
2. where
3. order by
4. group by
5. top
6. like
7. having
/*

drop table employe
truncate table employe


create table employe
(
id int primary key,
Name varchar(30) not null,
email varchar(40) unique,
adress varchar(50) default 'sxr',
age int check(age>=18),
salary int
);
INSERT INTO employe (id, name, email, adress, age, salary)
VALUES(1, 'Rahul Sharma', 'rahul@gmail.com', 'Delhi', 25, 35000),
(2, 'Amit Kumar', 'amit@gmail.com', 'Mumbai', 28, 45000),
(3, 'Priya Singh', 'priya@gmail.com', 'Bangalore', 24, 30000),
(4, 'Neha Verma', 'neha@gmail.com', 'Pune', 27, 40000),
(5, 'Arjun Mehta', 'arjun@gmail.com', 'Jaipur', 30, 55000),
(6, 'Sneha Gupta', 'sneha@gmail.com', 'Chandigarh', 26, 38000),
(7, 'Vikram Singh', 'vikram@gmail.com', 'Srinagar', 32, 60000),
(8, 'Anjali Sharma', 'anjali@gmail.com', 'Hyderabad', 23, 28000),
(9, 'Rohit Malhotra', 'rohit@gmail.com', 'Chennai', 29, 50000),
(10, 'Pooja Reddy', 'pooja@gmail.com', 'Kolkata', 25, 32000),
(11, 'Karan Patel', 'karan@gmail.com', 'Ahmedabad', 35, 75000),
(12, 'Simran Kaur', 'simran@gmail.com', 'Amritsar', 31, 65000),
(13, 'Aditya Joshi', 'aditya@gmail.com', 'Dehradun', 22, 25000),
(14, 'Meera Nair', 'meera@gmail.com', 'Kochi', 28, 42000),
(15, 'Sahil Khan', 'sahil@gmail.com', 'Srinagar', 26, 48000),
(16, 'Riya Kapoor', 'riya@gmail.com', 'Noida', 24, 33000),
(17, 'Manish Yadav', 'manish@gmail.com', 'Lucknow', 33, 58000),
(18, 'Divya Iyer', 'divya@gmail.com', 'Mysore', 27, 39000),
(19, 'Farhan Ahmed', 'farhan@gmail.com', 'Jammu', 30, 52000),
(20, 'Tanya Das', 'tanya@gmail.com', 'Bhopal', 29, 46000)

select * from employe
order by age desc

select * from employe
where id =11


select * from employe
where age>25


select top 2 * from employe
order by age desc

select top 3 * from employe
order by salary desc

select * from employe
where adress = 'Srinagar' and salary > 10000


select * from employe
where adress = 'Srinagar' or salary > 100000


select * from employe
where salary >30000 and salary<=50000

select * from employe -----2nd method..
where salary between 30000 and 50000


select * from employe-----names ending with 'a'
where name like '%a'

select * from employe-----start with 's'
where name like 's%'

select * from employe
where name like 't%'
/*
use ilsdb
--aggregate functions
1.sum
2.max
3.min
4.avg
count
/*

select * from employe

select adress, count(*) from employe
group by adress

select max(salary) as max_salary from employe
select avg(salary) from employe

select adress,max(salary) from employe
group by adress

select age,max(salary) from employe
select * from train

use ilsdb
select * from employe


select adress,count(*)from employe-----more than one persons from same adress..
group by adress
having count(*)>1

select adress,avg(salary)from employe
group by adress
having avg(salary)>35000

select adress,sum(salary) from employe-----total combined salary from an adress...
group by adress
having sum(salary)>100000

select adress,count(*) as no_persons from employe
group by adress
order by no_persons desc
select adress,avg(age) from employe-----avg age>27...
group by adress
having avg(age)>27u
/*
use haji
drop database haji
create database haji
use ilsdb
alter table employe
add rating ints

select * from employe

update employe
set rating =10
where id=1
/*
use ilsdb
drop table employe

create table department
(
deptid int primary key,
deptname varchar(39),
deptlocation varchar(20)
)
drop table department

select * from department

create table employe
(
emplid int primary key,
emplname varchar(20),
salary int,
age int,
deptid int,
foreign key(deptid) references department(deptid)
)
drop table employe

select * from employe













 
























