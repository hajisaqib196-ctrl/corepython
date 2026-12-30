/*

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

insert into department(deptid,deptname,deptlocation)
values(1,'edu','sgr'),(2,'health','bla'),(3,'skill','la')

select * from department

INSERT INTO employe (emplid, emplname, salary, age, deptid)
INSERT INTO employe VALUES (1, 'Rahul', 30000, 25, 1);

INSERT INTO employe VALUES (2, 'Amit', 35000, 28, 2);

INSERT INTO employe VALUES (3, 'Priya', 40000, 26, 3);

INSERT INTO employe VALUES (4, 'Sahil', 32000, 24, 1);

INSERT INTO employe VALUES (5, 'Neha', 45000, 29, 2);

INSERT INTO employe VALUES (6, 'Rohit', 28000, 23, 3);

INSERT INTO employe VALUES (7, 'Anjali', 42000, 27, 1);

INSERT INTO employe VALUES (8, 'Vikram', 38000, 30, 2);

INSERT INTO employe VALUES (9, 'Pooja', 31000, 22, 3);

INSERT INTO employe VALUES (10, 'Arjun', 50000, 32, 1);

INSERT INTO employe VALUES (11, 'Simran', 36000, 26, 2);

INSERT INTO employe VALUES (12, 'Karan', 33000, 25, 3);

INSERT INTO employe VALUES (13, 'Sneha', 47000, 28, 1);

INSERT INTO employe VALUES (14, 'Mohit', 29000, 24, 2);

INSERT INTO employe VALUES (15, 'Kavita', 41000, 31, 3);

INSERT INTO employe VALUES (16, 'Aditya', 39000, 27, 1);

INSERT INTO employe VALUES (17, 'Riya', 34000, 23, 2);

INSERT INTO employe VALUES (18, 'Varun', 44000, 29, 3);

INSERT INTO employe VALUES (19, 'Isha', 37000, 26, 1);

INSERT INTO employe VALUES (20, 'Manish', 52000, 33, 2);

select * from employe

select max(salary) from employe

/*Subqueries..


1--- 2nd largest salary;
select max(salary) from employe
where salary<(select max(salary) from employe)

select avg(salary) from employe
where salary<(select avg(salary) from employe)

select emplname,salary from employe
where salary<(select avg(salary) from employe

----Department of sahil or employes working in same dept as sahil.....
select * from employe
where deptid = (
select deptid from employe
where emplname='sahil'
)

/*

--3rd largest salary
select max(salary) from employe----max salary
where salary<(select max(salary) from employe----2nd max
where salary<(select max(salary) from employe)----3rd max
)
---employes having same salary as sahil
select * from employe
where salary =(
select salary from employe
where emplname='sahil'
)
use master

---highest salary for all deptts(HR,CS,SALES)
select * from employe e
where salary=(
select max(salary) from employe
where deptid = e.deptid
)

/*
3---employes earning less than the min salary in deptt.2
SELECT *FROM employe
WHERE salary < (
SELECT MIN(salary)FROM employe 
WHERE deptid = 2
);

4----- Find employees whose salary is greater than Rahul's salary.

SELECT *
FROM employe
WHERE salary > (
    SELECT salary
    FROM employe
    WHERE emplname = 'Rahul'
);
5--- Find employees who have the same salary as the maximum salary in department 1.

SELECT *
FROM employe
WHERE salary = (
    SELECT MAX(salary)
    FROM employe
    WHERE deptid = 1
);
2. Intermediate subqueries
---6 Find employees who work in the same department as Amit.

SELECT *
FROM employe
WHERE deptid = (
    SELECT deptid
    FROM employe
    WHERE emplname = 'Amit'
);
7. Find employees who earn more than the average salary of department 1 i.e >39500.

SELECT *
FROM employe
WHERE salary > (
    SELECT AVG(salary)
    FROM employe
    WHERE deptid = 1
);
8. Find employees whose age is greater than the average age of all employeesi.e (>26)

SELECT *
FROM employe
WHERE age > (
    SELECT AVG(age)
    FROM employe
);
9. Find employees who work in departments where at least one employee earns more than 45,000.

SELECT *
FROM employe
WHERE deptid IN (
    SELECT deptid
    FROM employe
    WHERE salary > 45000
);
10. Find employees who earn the second-highest distinct salary.

SELECT *
FROM employe
WHERE salary = (
    SELECT MAX(salary)
    FROM employe
    WHERE salary < (
        SELECT MAX(salary)
        FROM employe
    )
);
3. Advanced subqueries
11. Find employees whose salary is greater than their department's average salary.


sql
SELECT e.*
FROM employe e
WHERE e.salary > (
    SELECT AVG(e2.salary)
    FROM employe e2
    WHERE e2.deptid = e.deptid
);
12. Find the highest-paid employee in each department.


sql
SELECT *
FROM employe e
WHERE salary = (
    SELECT MAX(e2.salary)
    FROM employe e2
    WHERE e2.deptid = e.deptid
);

13. Find employees who are older than all employees in department 3.

SELECT *
FROM employe
WHERE age > ALL (
    SELECT age
    FROM employe
    WHERE deptid = 3
);

14. Find employees who belong to departments having an average salary greater than 35,000.

SELECT *
FROM employe
WHERE deptid IN (
    SELECT deptid
    FROM employe
    GROUP BY deptid
    HAVING AVG(salary) > 35000
);

15. Find employees whose salary is greater than the average salary of employees who are older than 25.

SELECT *
FROM employe
WHERE salary > (
    SELECT AVG(salary)
    FROM employe
    WHERE age > 25
);
/*
use ilsdb
---- age>avg age and salary>30k,deptid='sahil'

select * from employe e
where age>(
select avg(age) from employe
where salary>3000 and
e.deptid= (
select deptid from employe
where emplname='sahil'
)

)

/*
use ilsdb
select * from employe
select * from department
JOIN:it is used to retrieve data from different tables(matchesd ones)..

select e.emplname,d.deptname from employe e join department d
on e.deptid= d.deptid

--- employes not having any deptt yet...
insert into employe(emplid,emplname,salary,age)
values(21,'saqib',15000,23),(22,'suhail',25000,25)

left join:returns all rows from left side and matched rows from right side.....

select e.emplname,d.deptname from employe e left join department d
on e.deptid=d.deptid

insert into department(deptid,deptname,deptlocation)
values(4,'hr','london'),(5,'cricket','ca')

RIGHT JOIN:returns all rows from right side and matches ones from left side..

select e.emplname,d.deptname from employe e right join department d
on e.deptid = d.deptid

FULL JOIN:returns all rows left as well as right(matched or unmatched)..

select e.emplname,d.deptname from employe e full join department d
on e.deptid = d.deptid
/*
---SOME QUESTIONS:
--1:display employe names,salaries,dept names of employes earning more than companys avg salary...i,e>38150

select e.emplname,e.salary,d.deptname from employe e join department d
on e.deptid=d.deptid where salary>(
select avg(salary) from employe

--2:find employe whose avg salary is greater than their own depts avg salary.......only 8 r those,,

select e.emplname,e.salary,d.deptname from employe e join department d
on e.deptid=d.deptid where salary>(
select avg(e2.salary) from employe e2
where e.deptid= e2.deptid
)
----3:employes working in the dept(any) having highiest avg salary..it was 'edu' dept...

select e.emplname,e.salary,d.deptname from employe e join department d
on e.deptid=d.deptid
where e.deptid=(
select top 1 deptid from employe
group by deptid
order by avg(salary) desc
)
--4:find the employes working in the same dept as sahil..i.e dept id ='1'wale..

select e.emplname,e.salary,d.deptname from employe e join department d
on e.deptid=d.deptid
where e.deptid=(
select deptid from employe
where emplname='sahil'
)
/*
WINDOWS FUNCTION:--SQL window functions perform calculations across a set of rows related to the current
--row without collapsing the rows into a single output.

--Group by:it gives us total sumary not individual results..

select deptid,avg(salary)from employe
group by deptid

update employe
set salary=47000
where emplid=5
select * from employe

---Gives its own row no.
select * , row_number() over(order by salary desc) as rn
from employe

---Skips the iteration..
select *,rank() over(order by salary desc) as rk
from employe

----Maintans the iteration..
select *,dense_rank() over(order by salary desc) as rk
from employe

-----Avg salary of employes in each dept...
select emplname,salary,deptid,
avg(salary) over(partition by deptid) as avg_salary
from employe

select emplname,salary,deptid,
sum(salary) over(partition by deptid) as sum_salary
from employe

---Avg salary as well as sum salary of each dept.....
select emplname,salary,deptid,
avg(salary) over(partition by deptid) as avg_salary,
sum(salary) over(partition by deptid) as sum_salary
from employe
/*

---Diffrence bw individual employe salary and companys avg salary of all 3 dept's overall...
select emplname,salary,deptid,
avg(salary) over(partition by deptid) as avg_salary,
salary-avg(salary) over(partition by deptid) as difference
from employe

----finding previous salaries of employes..
select emplname,deptid,salary,
lag(salary,1) over(partition by deptid order by salary desc) as prev_salary
from employe
----finding next salaries in advance...
select emplname,deptid,salary,
lead(salary,1) over(partition by deptid order by salary desc) as next_salary
from employe
/*
---CTE:(common table expressionl):it stores the data temporary which means that we have to execute the query again and again..
E.g,
with akka as(
select emplname,salary,deptid,
avg(salary) over(partition by deptid) as avg_salary
from employe
)
select * from akka

---VIEW:it gets stored permanently in the database hence can be used multiple times by selecting only 1-line
---it does't perform any actions(delete,alter etc) it simply shows us the existing data,nothing else...
--E,g;
create view windowsq as
(
select e.emplname,e.salary,d.deptname from employe e join department d
on e.deptid=d.deptid
where e.deptid=(
select top 1 deptid from employe
group by deptid
order by avg(salary) desc
)
)
select * from windowsq

create view second as
select avg(salary)as second_lar from employe
where salary<(select avg(salary) from employe)

select * from second

drop view second
create view same as
select * from employe
where deptid = (
select deptid from employe
where emplname='sahil'
)
select * from same
/*

---PROCEDURES IN SQL:a stored procedure is a saved,precompiled block of sql code stored directly inside a database that u can execute repeatedly like a function.Instead of rewriting the same complex queries again and again
--we can save the logic once,and call it by name...

create procedure getalldata
as
begin
select * from employe
end
getalldata

create procedure getemployebyid
@id int
as 
begin
select * from employe
where emplid=@id
end

getemployebyid @id=11
getemployebyid 10

create procedure getemployebyname
@name varchar(20)
as 
begin
select * from employe
where emplname=@name
end

getemployebyname'sahil'

alter procedure getemployebyname
@id int,
@name varchar(30)
as
begin
select * from employe
where emplname=@name or emplid=@id
end

getemployebyname 4, 'sahil'
getemployebyname 4

create procedure insertdata
@id int,
@name varchar(20),
@salary int,
@age int,
@deptid int
as 
begin 
insert into employe(emplid,emplname,salary,age,deptid)
values(@id,@name,@salary,@age,@deptid)
end 
insertdata 21,'saqib',30000,21,2

---1. Common built-in SQL Server stored procedures:
Stored Procedure	Purpose
sp_help:	Displays information about a database object.

sp_helpdb:	Displays information about databases.

sp_helptext:	Displays the definition of a stored procedure, view, or function.

sp_tables:	Lists tables in the current database.

sp_columns:	Displays column information of a table.

sp_databases:	Lists available databases.

sp_who:	Displays information about current users and sessions.

sp_who2:	Provides detailed session information.

sp_spaceused:	Shows space used by a database or table.

sp_rename:	Renames a database object.

sp_server_info:	Displays SQL Server information.

sp_lock	Displays: information about locks.

sp_rename 'employe','employee'
select * from employee

sp_columns 'employee'

sp_helpconstraint 'employee'

sp_depends 'employee'

sp_fkeys 'employee'

sp_pkeys 'department'

---server realted stored procedures:

sp_helpserver

sp_monitor

sp_helptext 'getemployebyid'

/*

 create table student(
 id int primary key,
 name varchar(29) not null,
 age int check(age>20),
 email varchar(30) unique,
 )

 alter table student
 drop column id

 alter table student
 drop constraint PK__student__3213E83F92D6D377---(its adress in the database)-----ist we have to delete constraint as everything is stored in the database as an object..


 select * from student

 select * from student

 /*
 

----Trigger:A Trigger in SQL is a special type of stored procedure that automatically executes or fires
when a specific event occurs in a database table.
---mostly used with DML...

select * from employee

insert into employee(emplid,emplname,salary,age,deptid)
  values(23,'haji',39999,21,2)

  1.create trigger insrt_std
  on employee
  after insert
  as begin
  print('insertion succesful')
  end

  2.create trigger del_row
  on employee
  after delete
  as begin
  print('deletion succesful')
  end

  delete from employee
  where emplid=23

  3.create trigger insrt_empl
  on employee
  after update
  as begin
  print('updation succesful')
  end

  update employee
  set emplname='islam'
  where emplid=22

  --sp_rename 'insrt_empl','insert_upd'

  --drop trigger insert_upd

  /*
  select * from employee
  update employee
  set emplname='mahachev'
  where emplid=23


  --A transaction in SQL means performing a group of SQL operations together as one task.

---In simple words, a transaction makes sure that all operations are completed successfully, or all are cancelled.

create table account
(
tranId int,
name varchar(30),
balance int

)
insert into account values(1,'saqib',2000),(2,'suhail',3000)


select * from account

begin transaction
begin try
update account set balance = balance-500 where tranId=1
--
--
--
--
update account set balance = balance+500 where tranId=2
commit---allow permamant change
end try
begin catch
rollback----if anything goes wrong,then roll back
end catch

---Important Transaction Commands:

START TRANSACTION:	Starts a transaction.

COMMIT:	Saves all changes permanently.

ROLLBACK:	Cancels the changes.
begin transaction
update account
set balance= balance+400 
where tranId=1
rollback
select * from account

SAVEPOINT:	Creates a point to return to.

/*
ACID Properties:
These are the four main properties of transactions:
1. Atomicity: All work happens or nothing happens.
2. Consistency: Database remains correct(valid state to valid during transactions to occur succesfully).
3. Isolation: Transactions work independently(no interference among concurrent transactions so that they can't see each
              others unfinished work..
             
4. Durability: Saved changes remain permanent.

Indexing in SQL:like copy index page..
Indexing in SQL is a technique used to find data quickly from a database table.

In simple words, an index helps SQL search for data faster instead of checking every row one by one.---

--a. Clustered Index:this automatically gets formed by pry key constraint like id..
A clustered index determines the physical order in which table records are stored (depending on the database system).

Example: Records may be organized according to student ID.

--b. Non-Clustered Index:adding an email,name to easily identify an employee..
A non-clustered index is stored separately from the actual table data. It helps SQL find records quickly.

Example: Finding students using their names without changing the physical order of the table.


sp_helpindex employee

create nonclustered index index_name
on employee(emplname)

drop index index_name on employee



















