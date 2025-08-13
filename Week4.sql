show databases;
drop database if exists DBEx1;
create database DBEx1;
use DBEx1;
show tables;

drop table if exists employees;
create table Employees(LName varchar(20), IDN int, Salary decimal(20, 2), Deduction decimal(20, 2));
describe employees;
insert into Employees values ('Peter', 1, 1000, 10), ('Mary', 12, 2000, 0),
('Tony', 22, 4000, 32), ('Mike', 17, 4000, 10), ('John', 93, null, null);
select * from employees;

drop table if exists IRAs;
create table IRAs(IDN int, IRA_acct varchar(12), Balance decimal(20, 2));
describe iras;
insert into IRAs values(1, 'A1', 100), (22, 'A2', 200), (22, 'A3', 400), (93, 'A4', 500);
select * from iras;

drop table if exists addresscity;
create table AddressCity(IDN int, CompanyCity varchar(22), HomeCity varchar(22) );
describe addresscity;
insert into addresscity values (1, 'Saint Louis', 'Saint Louis'), (12, 'Saint Louis',
'Chesterfield'),
(22, 'Chesterfield', 'Saint Louis'), (93, 'Chesterfield', 'Chesterfield'), (17, 'Fenton',
'Fenton');
select * from addresscity;

SET sql_mode = (SELECT REPLACE(@@sql_mode, 'ONLY_FULL_GROUP_BY', ''));

select IDN, Sum(balance) as TotalBalance, count(IRA_Acct) as NumAccts from iras group by IDN;
select LName, sum(balance) as TotalBalance, count(IRA_Acct) as NumAccts from employees e, iras i 
where e.idn = i.idn group by LName, e.IDN;
select LName, Sum(balance) as TotalBalance, count(IRA_Acct) as NumAccts from Employees e left join 
IRAs i on e.IDN = i.IDN group by LName, i.IDN;
select sum(balance) as TotalB, count(IRA_acct) as NumAccts, max(balance) as MaxB, min(balance) as MinB,
avg(balance) as AverageB from IRAs;
select LName, sum(balance) as TotalB, count(IRA_acct) as NumAccts, max(balance) as MaxB, min(balance)
as MinB, avg(balance) as AverageB from Employees e, IRAs i where e.idn = i.idn group by LName, e.idn;
select homecity, sum(balance) as TotalB, count(IRA_Acct) as TotalAccts, max(balance) as MaxB, min(Balance)
as MinB, round(avg(Balance), 2) as AverageB from addresscity a, IRAs i where a.idn = i.idn group by homecity;
select avg(salary) from employees;
select avg(salary) from employees where salary is not null;
select LName, Salary from employees where salary > (select avg(salary) from employees);
select LName, salary, sum(balance) as TotalB from employees e, iras i
where e.idn=i.idn and salary >= 2000 group by LName, e.idn
having TotalB > (select avg(balance) from iras);
select idn, sum(balance) as TotalB, count(IRA_Acct) as TotalAccts, max(balance) as MaxB, min(Balance)
as MinB, avg(Balance) as AverageB from IRAs group by idn;
select avg(t1.TotalB) as averageBalance from 
(select idn, sum(balance) as TotalB, count(IRA_Acct) as TotalAccts, max(balance) as MaxB, min(Balance)
as MinB, avg(Balance) as AverageB from IRAs group by idn) as t1;
select sum(balance)/count(distinct IDN) as averageBalance from iras;
select LName from employees where IDN in (select IDN from IRAs where balance > 200);
select LName, balance from employees e, iras i where e.idn = i.idn and balance >= (select max(balance)
from iras);
select LName, TotalB, NumAccts from (select idn, sum(balance) as TotalB, count(IRA_Acct) as NumAccts
from IRAs group by idn) as t1, employees e where e.idn = t1.idn and TotalB >= (select max(TotalB2) from
(select sum(balance) as TotalB2 from IRAs group by idn) t2);
select LName, TotalB, NumAccts from (select idn, sum(balance) as TotalB, count(IRA_acct) as NumAccts from
IRAs group by idn) as t1, employees e where e.idn = t1.idn having TotalB >= (select max(TotalB2) from
(select sum(balance) as TotalB2 from IRAs group by idn) t2);
select idn, lname, salary from employees where idn in (select idn from iras);
select idn, salary from employees where salary > any(select salary from employees);
select idn, balance from iras where balance >= all(select balance from iras);
select companycity, max(salary) as MaxS from employees e, addresscity a where e.idn = a.idn
group by companycity;
select LName, e.IDN, Salary, a.CompanyCity from employees e, addresscity a, (select companycity, 
max(salary) as MaxS from employees e, addresscity a where e.idn = a.idn group by companycity)t1
where e.idn = a.idn and a.companycity = t1.companycity and salary = MaxS;

select LName, salary, sum(balance) as TotalB from employees e, iras i where e.idn=i.idn and salary 
>= 2000 group by LName, e.idn having TotalB > (select avg(balance) from iras);

select LName, Salary, Deduction, sum(Balance) as TotalB from employees e, iras i where e.idn = i.idn
and Deduction >= 10 group by LName, e.idn having Deduction < (select avg(deduction) from employees);

select LName, TotalBalance from (select idn, sum(balance) as TotalBalance from IRAs group by idn) as
t1, employees e where e.idn = t1.idn and TotalBalance >= (select max(TotalBalance2) from (select
sum(balance) as TotalBalance2 from IRAs group by idn)t2);
