show databases;
drop database if exists DBEx1;
create database DBEx1;
show databases;
use DBEx1;
show tables;

drop table if exists employees;
create table Employees(LName varchar(20), IDN int, Salary decimal(20, 2), Deduction decimal(20, 2));
describe employees;
insert into Employees values('Peter', 1, 1000, 10), ('Mary', 12, 2000, 0), ('Tony', 22, 4000, 32),
('Mike', 17, 4000, 10), ('John', 93, null, null);

select * from employees;

drop table if exists IRAs;
create table IRAs(IDN int, IRA_acct varchar(12), Balance decimal(20, 2));
describe IRAs;
insert into IRAs values(1, 'A1', 100), (22, 'A2', 200), (22, 'A3', 400), (93, 'A4', 500);
select * from iras;

drop table if exists addresscity;
create table AddressCity(IDN int, CompanyCity varchar(22), HomeCity varchar(22));
insert into addresscity values(1, 'Saint Louis', 'Saint Louis'), (12, 'Saint Louis', 'Chesterfield'),
(22, 'Chesterfield', 'Saint Louis'), (93, 'Chesterfield', 'Chesterfield'), (17, 'Fenton', 'Fenton');
select * from addresscity;