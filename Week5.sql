show databases;
drop database if exists DBEx2;
create database DBEx2;
show databases;
use DBEx2;
show tables;

drop table if exists Employees;
create table Employees(
	LName varchar(12) NOT NULL,
	BirthDay date NOT NULL,
    IDN int NOT NULL PRIMARY KEY,
    Salary decimal(20, 2) NULL DEFAULT 0,
    Deduction decimal(20, 2) NULL DEFAULT 0);
describe Employees;

select * from Employees;
insert into Employees values ('Peter', '1986-9-6', 1, 1000, 10),
	('Mary', '1996-9-6', 12, 2000, 0),
    ('Tony', '1989-7-9', 22, 4000, 32),
    ('Mike', '1999-11-12', 17, 4000, 10),
    ('John', '1980-3-2', 93, null, null);
select * from Employees;

select LName, DATE_FORMAT(BirthDay, '%W, %M %d, %Y') as Birth_Date from employees;

SELECT CONCAT(LName, ' was born on ', DATE_FORMAT(BirthDay, '%W, %M %d, %Y')) as BornDate FROM employees;

select concat(LName, ' is ', year(now()) - year(birthday), ' years old.') as CurrentAge from employees;

insert into Employees values('Tom', '1999-11-12', 22, 600, 9);

drop table if exists IRAs;
create table IRAs(
	FK_IDN int NOT NULL,
    IRA_acct varchar(12),
    Balance decimal(20, 2),
    FOREIGN KEY (FK_IDN) REFERENCES Employees (IDN));
describe iras;
select * from iras;
insert into IRAs values(1, 'A1', 100),
	(22, 'A2', 200),
    (22, 'A3', 400),
    (93, 'A4', 500);
select * from iras;

update iras set FK_IDN = FK_IDN + 1;

drop table if exists AddressCity;
create table AddressCity(
	FK_IDN int NOT NULL,
    CompanyCity varchar(22),
    HomeCity varchar(22),
    FOREIGN KEY (FK_IDN) REFERENCES Employees(IDN));
describe addresscity;
select * from addresscity;
insert into addresscity values (1, 'Saint Louis', 'Saint Louis'),
	(12, 'Saint Louis', 'Chesterfield'),
    (22, 'Chesterfield', 'Saint Louis'),
    (93, 'Chesterfield', 'Chesterfield'),
    (17, 'Fenton', 'Fenton');
select * from addresscity;

delete from employees where IDN = 22;

insert into addresscity values (6, 'Saint Louis', 'Fenton');
insert into addresscity values (9, 'Fenton', 'Saint Louis');
insert into addresscity values (22, 'BCA', 'Saint Louis');
select * from addresscity;

delete from addresscity where CompanyCity = 'BCA';
select * from addresscity;

alter table addresscity add WorkCity varchar(22) NULL;
select * from addresscity;

update addresscity set workcity = companycity;
select * from addresscity;

insert into addresscity values (4, 'ABC4', 'Saint Louis', 'ABC4a');
insert into addresscity values (17, 'ABC4', 'Saint Louis', 'ABC4a');
select * from addresscity;

select now();
select current_timestamp;
select year(now()) - year('1986-9-6') as age;
select year('2017/08/25') AS DatPartString;
select month('2017/08/25') AS DatePartString;
select monthname('2017/08/25') as DatePartString;
select day('2017/08/25') as DatePartString;
select dayofmonth('2017/08/25') as DatePartString;
select dayofyear('2017/08/25') as DatePartString;
select dayofweek('2017/08/25') as DatePartString;
select dayname('2017/08/25') as DatePartString;
select date('2017/08/25') as DatePartString;
select year(now()) - year('1956-9-6') as YearsOld;

select DATE_FORMAT('1997-10-04 22:23:00', '%W %M %Y') as FEx;
select DATE_FORMAT('1997-10-04 22:23:00', '%W, %M %d, %Y') as FEx;
select DATE_FORMAT('1997-10-04 22:23:00', '%W, %M %D, %Y') as FEx;

select DATE_FORMAT('1997-10-04 22:23:00', '%W %M %Y') as FEx;
select DATE_FORMAT('1997-10-04 22:23:00', '%W %M %d %Y') as FEx;
select DATE_FORMAT('1997-10-04 22:23:00', '%W %M %D %Y') as FEx;

select DATE_FORMAT('1997-10-04 22:23:00', '%w %m %Y') as FEx;
select DATE_FORMAT('1997-10-04 22:23:00', '%w- %m- %Y') as FEx;
select DATE_FORMAT('1997-10-04 22:23:00', '%d- %m- %Y') as FEx;
select DATE_FORMAT('1997-10-04 22:23:00', '%m/ %d/ %Y') as FEx;

drop view if exists viewex1;
select LName, salary from employees where Salary < 3000;

create view viewex1 as select LName, salary from employees where salary < 3000;
select * from viewex1;

drop view if exists viewex2;
select * from iras where balance < 300;

create view viewex2 as select * from iras where balance < 300;
select * from viewex2;

select * from viewex2 where balance < 150;

select * from employees;
select * from viewex1;

update viewex1 set salary = salary + 1000;
select * from employees;
select * from viewex1;
select LName, salary from employees where salary < 3000;

update employees set salary = salary + 100;
select * from employees;
select * from viewex1;

select LName, Salary, sum(balance) as Total_IRAB from employees, IRAs where idn = fk_idn group by idn;

create or replace view viewex3 as select LName, Salary, sum(balance) as Total_IRAB from employees,
	IRAs where idn = fk_idn group by idn;
select * from viewex3;

select LName, Salary, count(IRA_acct) as NumAccts, sum(balance) as Total_IRAB from employees, IRAs
	where idn = FK_idn group by idn;
create or replace view viewex4 as select LName, Salary, count(IRA_acct) as NumAccts, sum(balance) as Total_IRAB from employees, IRAs
	where idn = FK_idn group by idn;
select * from viewex4;

create table Tableviewex4 as select LName, Salary, count(IRA_acct) as NumAccts, sum(balance) as TotalIRAB
	from Employees, IRAs where idn = FK_idn group by idn;
select * from iras;

update IRAs set balance = balance + 50 where balance < 300;
select * from iras;

select * from viewex4;
select * from Tableviewex4;

create or replace view viewex5 as select LName, Salary, sum(balance) as Total_IRAB from
employees, IRAs where idn = fk_idn group by idn;
select * from viewex3;

create or replace view viewQ as select LName, DATE_FORMAT(BirthDay, '%M %d, %Y') as BirthDay, 
	sum(balance) as Total_IRAB from employees, IRAs where idn = fk_idn group by idn;
select * from viewQ;
select LName, year(now()) - year(birthday) as CurrentAge from employees;

select LName, DATE_FORMAT(Birthday, '%Y') as BirthDay, sum(balance) as Total_IRA from employees, IRAs where
idn = fk_idn group by idn;

create or replace view viewQ as select LName, DATE_FORMAT(BirthDay, '%Y') as BirthDay, 
	sum(balance) as Total_IRA from employees, IRAs where idn = fk_idn group by idn;
select * from viewQ;

create table Students(SName varchar(12) NOT NULL, BirthDay date NOT NULL, SIDN varchar(12) NOT NULL PRIMARY KEY);
create table Courses(
	FK_SIDN varchar(12) NOT NULL,
    CName varchar(15),
    Credits int NOT NULL,
    FOREIGN KEY (FK_SIDN) REFERENCES Students (SIDN));
    
insert into Students values ('Tom', '1995-8-7', 190),('Anna', '1996-12-24', 196),('Roy', '1991-7-14', 245);
insert into Courses values (190, 'Chemistry', 3), (196, 'Algebra', 3), (245, 'Internship', 4), (196, 'English', 3), (190, 'Public Speaking', 3);
select SName, year(now()) - year(birthday) as CurrentAge from students;

select SName, SIDN, count(CName) as TotalCourses, 
sum(Credits) as TotalCredits from students, courses where SIDN = FK_SIDN group by SIDN;
create or replace view viewS1 as select SName, SIDN, count(CName) as TotalCourses, 
sum(Credits) as TotalCredits from students, courses where SIDN = FK_SIDN group by SIDN;
select * from viewS1;