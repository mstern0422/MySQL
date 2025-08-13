show databases;
drop database if exists DBEx1;
create database DBEx1;
show databases;
use DBEx1;
show tables;

create table Employees(LName varchar(20), IDN int, Salary decimal(20, 2),
Deduction decimal(20, 2));
describe employees;
insert into Employees values ('Peter', 1, 1000, 10), ('Mary', 12, 2000, 0),
('Tony', 22, 4000, 32), ('Mike', 17, 4000, 10), ('John', 93, null, null);
select * from employees;

create table IRAs(IDN int, IRA_acct varchar(12), Balance decimal(20, 2));
describe iras;
insert into IRAs values(1, 'A1', 100), (22, 'A2', 200), (22, 'A3', 400), (93, 'A4', 500);
select * from iras;

create table AddressCity(IDN int, CompanyCity varchar(22), HomeCity varchar(22) );
describe addresscity;
insert into addresscity values (1, 'Saint Louis', 'Saint Louis'), (12, 'Saint Louis',
'Chesterfield'),
(22, 'Chesterfield', 'Saint Louis'), (93, 'Chesterfield', 'Chesterfield'), (17, 'Fenton',
'Fenton');
select * from addresscity;

select lname, e.idn, salary, homecity from employees e, addresscity a where e.idn = a.idn and
salary < 3000;
create table TempTable1 select lname, e.idn, salary, homecity from employees e, addresscity a where
e.idn = a.idn and salary < 3000;
select * from TempTable1;

insert into TempTable1 values ('Smith', 51, 3000, 'Fenton');
select * from TempTable1;

insert into TempTable1 values ('Smith1', 52, 3000, 'Fenton1'), ('Smith2', 53, 3500, 'Fenton2'), 
('Smith3', 54, 3800, 'Fenton3');
select * from TempTable1;

insert into TempTable1 (LName, Salary) values ('Adam', 7000);
select * from TempTable1;

insert into TempTable1 (LName, Salary) values ('Adam1', 7000), ('Adam2', 7700), ('Adam3', 7900);
select * from TempTable1;
insert into TempTable1 (Salary, LName) values (9000, 'Abe');
select * from TempTable1;
insert into TempTable1 (Salary, LName) values (9100, 'Abe1'), (9200, 'Abe2'), (9300, 'Abe3');
select * from TempTable1;

select IDN, LName, Deduction from Employees where salary < 2500;
create table TempTable2 select IDN, LName, Deduction from employees where salary < 2500;
select * from TempTable2;

select * from IRAs where balance >= 400;
insert into TempTable2 select * from IRAs where balance >= 400;
select * from TempTable2;

select LName, Salary, homecity from employees e, addresscity a where e.idn = a.idn and salary < 3000;
select * from TempTable1;
insert into TempTable1 (LName, Salary, homecity) select LName, Salary, homecity from employees e,
addresscity a where e.idn = a.idn and salary < 3000;
select * from TempTable1;

select * from TempTable1;
update TempTable1 set salary = salary*(1.2) where salary < 3000 and salary is not NULL;
select * from TempTable1;
update TempTable1 set salary = salary+70 where salary is not NULL;
select * from TempTable1;

delete from TempTable1 where homecity is NULL;
select * from TempTable1;

delete from TempTable1 where Salary between 2000 and 3500;
select * from TempTable1;

delete from TempTable1 where homecity = 'Saint Louis';
select * from TempTable1;

select * from TempTable2;
select IDN from IRAs;
delete from TempTable2 where IDN not in (select IDN from IRAs);
select * from TempTable2;

delete from TempTable1;
select * from TempTable1;

select count(IDN) as NumofEmployees from employees where salary is not NULL;
select homecity, count(IDN) as NumofEmployees from addresscity group by homecity;

select homecity, count(a.IDN) as NumofEmployees from employees e, addresscity a where e.idn = a.idn
and salary is not NULL group by homecity;

insert into TempTable1 (Salary, LName) values (9100, 'Abe1'), (9200, 'Abe2'), (9300,
'Abe3') ;
select * from TempTable1;

insert into TempTable1 (IDN, LName) values (18, 'Ben'), (29, 'Greg');
select * from TempTable1;

create table TEmployees select * from Employees;
select * from TEmployees;
update TEmployees set salary = salary*(1.15) where salary between 1000 and 3000;
select * from TEmployees;
delete from TEmployees where Deduction <= 20;
select * from TEmployees;