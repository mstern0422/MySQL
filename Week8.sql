SET GLOBAL log_bin_trust_function_creators = 1;
show databases;
drop database if exists DBEx2;
create database DBEx2;
use DBEx2;
show tables;

show procedure status;
show function status;
show triggers;
show procedure status where db = 'dbex2';
show function status where db = 'dbex2';
show triggers in dbex2;

drop table if exists employees;
create table Employees(
LName varchar(12) NOT NULL,
BirthDay date NOT NULL,
IDN int NOT NULL PRIMARY KEY,
Salary Decimal(20,2) NULL DEFAULT 0 ,
Deduction decimal(20, 2) NULL DEFAULT 0 );

insert into Employees values ('Peter', '1986-9-6', 1, 1000, 10), ('Mary', '1996-9-6', 12, 2000,
0), ('Tony', '1989-7-9', 22, 4000, 32),
('Mike', '1999-11-12', 17, 4000, 10), ('John', '1980-3-2', 93, null, null);
select * from employees;

create table IRAs(
FK_IDN int NOT NULL, 
IRA_acct varchar(12),
Balance decimal(20, 2),
FOREIGN KEY (FK_IDN) REFERENCES Employees(IDN));

select * from iras;
insert into IRAs values(1, 'A1', 100), (22, 'A2', 200), (22, 'A3', 400), (93, 'A4', 500);
select * from iras;

create table AddressCity(
FK_IDN int NOT NULL, 
CompanyCity varchar(22),
HomeCity varchar(22),
FOREIGN KEY (FK_IDN) REFERENCES Employees(IDN));

insert into addresscity values (1, 'Saint Louis', 'Saint Louis'), (12, 'Saint Louis',
'Chesterfield'),(22, 'Chesterfield', 'Saint Louis'), (93, 'Chesterfield', 'Chesterfield'), (17, 'Fenton',
'Fenton');

select * from addresscity;

drop trigger if exists UpcaseLName;
delimiter //
create trigger UpcaseLName
	before
    update on Employees
    for each row
Begin
	Set new.LName = Upper(old.LName);
end//
delimiter ;

SHOW triggers in dbex2;
select * from employees;
update Employees set salary = salary + 100 where salary < 2000;
select * from employees;

create table EmployeesUpdateRecords(LName varchar(12), BirthDay date, IDN int,
	Salary Decimal(20, 2), Deduction decimal(20, 2), UpdateTime datetime);
select * from EmployeesUpdateRecords;

drop trigger if exists ReSetDeductionOnNewSalary;
delimiter //
create trigger ReSetDeductionOnNewSalary 
	before 
    update on Employees 
    for each row 
Begin
	set new.deduction = new.salary * (0.01);
    insert into EmployeesUpdateRecords
    values (old.LName, old.BirthDay, old.IDN, old.Salary, old.Deduction, now());
end//
delimiter ;

SHOW triggers in dbex2;
select * from employees;
update Employees set salary = salary + 100 where salary < 1500;
select * from employees;
select * from EmployeesUpdateRecords;

update Employees set salary = salary + 100 where salary < 3000;
select * from employees;
select * from EmployeesUpdateRecords;
update Employees set salary = salary + 100 where salary < 1000;
select * from employees;
select * from EmployeesUpdateRecords;

drop trigger if exists CheckSalaryOnEmployees;
delimiter //
create trigger CheckSalaryOnEmployees
	before
	update on Employees
    for each row
Begin
	if(new.Salary > 10000)
		then SIGNAL SQLSTATE 'HY000'
        set MESSAGE_TEXT = 'Salary too high, beyond consideration!';
	end if;
end//
delimiter ;

show triggers in dbex2;
update Employees set salary = salary + 9000 where salary > 2000;
select * from employees;

update Employees set Salary = Salary + 50 where Salary > 2000;
select * from employees;
select * from EmployeesUpdateRecords;

create table EmployeesAudit(LName varchar(12), BirthDay date, IDN int, Salary decimal(20,2),
	Deduction decimal(20, 2), InsertTime datetime);
    
select * from EmployeesAudit;
select * from employees;

drop trigger if exists EmployeesAfterInsert;
delimiter //
create trigger EmployeesAfterInsert
	after
    insert on Employees
    for each row
Begin
	insert into EmployeesAudit values (new.LName, new.BirthDay, new.IDN, new.Salary,
    new.Deduction, now());
end//
delimiter ;
