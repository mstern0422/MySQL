show databases; # Shows a list of all databases
drop database if exists DBEx1; # Drops/deletes the database DBEx1
create database DBEx1; # Creates a database names DBEx1
use DBEx1; # Use the database DBEx1 that was just created
show tables; # This statement shows the list of tables in the database DBEx1

select 'This is a query statement';
select 'This is a query statement' as example1; # Example1 after keyword as is the title of the result
select 2+5; # Shows a grid with 2+5 as the title, 7 is in the grid
select 2+5 as AdditionExample; # Changes the title to AdditionExample 

# varchar(n): string type variable, with n representing the max number of possible characters
# int: integer data type
# decimal(n, d): n is total number of digits, d is number of digits after decimal point

drop table if exists employees; # Drops table employees if it already exists
# Creates Employees table
create table Employees(
	LName varchar(20), IDN int, Salary decimal(20, 2), Deduction decimal(20, 2));
# Inserts three rows into Employees table
insert into Employees values('Peter', 1, 1000, 10), ('Mary', 12, 2000, 0), ('Tony', 22, 4000, 32);
select * from Employees; # Selects all rows from Employees table

drop table if exists IRAs;
create table IRAs(
	IDN int, IRA_acct varchar(12), Balance decimal(20, 2));
describe IRAs; # Shows grid of created columns with their type, if NULL, and if they have a key
insert into IRAs values(1, 'A1', 100), (22, 'A2', 200), (22, 'A3', 400), (93, 'A4', 500);
select * from iras;

drop table if exists addresscity;
create table AddressCity(
	IDN int, CompanyCity varchar(22), HomeCity varchar(22));
describe AddressCity;
insert into AddressCity values(1, 'Saint Louis', 'Saint Louis'), (12, 'Saint Louis', 'Chesterfield'),
	(22, 'Chesterfield', 'Saint Louis'), (93, 'Chesterfield', 'Chesterfield');
select * from AddressCity;

# Query statement to find the last name, IDN, salary, and net-pay of people in Employees table
select lname, idn, salary, deduction, salary-deduction as netpay from Employees;
show tables; # No table NetPayTable yet

# Create NetPay table containing result of above query
create table NetPayTable
	select lname, idn, salary, deduction, salary-deduction as netpay from employees;
show tables; # NetPayTable now exists
select * from NetPayTable;

# AVG(Exp): average of all Exp values
# COUNT(Exp): the number of Exp rows
# SUM(Exp): sum of all Exp values
# MIN(Exp): Smallest value of all Exp values
# MAX(Exp): largest value of all Exp values

select * from NetPayTable order by lname; # Records from NetPayTable in asc order by lname
select * from NetPayTable order by lname desc; # Records in decending order by lname

select count(IRA_Acct) as NumofAccts from iras; # Shows grid with # of accounts in IRAs table

# Query statement to find total # of cities where employees live
# Distinct is used to count the number of different values
select count(distinct homecity) as NumofDistinctHomeCities from AddressCity;
select * from NetPayTable order by salary desc; # Records from NetPayTable in desc order
select count(distinct idn) as NumofIDNs from iras; # Query to find # of people with IRA accounts
select avg(salary) as AverageSalary from Employees; # Finds avg salary of all employees

# Query to add rows to an existing table
select * from employees;
insert into Employees values('Mike', 17, 4000, 10);
select * from employees; # Shows table with newly added row

select * from AddressCity;
insert into AddressCity values(17, 'Fenton', 'Fenton');
select * from AddressCity;

# Query statement to find records of all employees with salary no greater than $3000
select * from Employees where salary <= 3000;
# Query to find records of all IRA accounts with balance below $500 and at least $200
select * from IRAs where balance < 500 and balance >= 200;
# Query to find highest/lowest salary of all employees
select max(salary) as HighestSalary from employees; # Highest salary
select min(salary) as LowestSalary from employees; # Lowest salary
# Different queries to find total # of salary earners
# NULL statement at end of query ensures only employees with salary value are counted
select count(salary) as NumofSalaryEarners from employees where Salary is not NULL;
select count(LName) as NumofSalaryEarners from employees where Salary is not NULL;
select count(*) as NumofSalaryEarners from employees where Salary is not NULL;
# Query to find average balance of all IRA accounts
select avg(Balance) as AVGBalance from IRAs;
# Query to find min/max/avg balance of all accounts
select min(Balance) as Min_Balance, max(Balance) as Max_Balance, avg(Balance) as AverageBalance from iras;

# Wildcard examples: 
# % symbol: used to specify a pattern of zero or more characters
# _ symbol: used to match exactly on character, ex: mat_hew
# NOT: logical operator, can be used alongside wildcards
# ESCAPE: used to escape pattern matching characters such % and _ if they form part of thet data

# Finding someone with 'T' in the name followed by at least one letter
select * from employees where LName like '%T_%';

select * from AddressCity where HomeCity like '%C_%';