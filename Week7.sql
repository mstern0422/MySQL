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

drop function if exists fex1;

delimiter //
create function fex1() returns varchar(50)
Begin
	Declare S varchar(50);
    Set S = ' Doing nothing function! ';
    Return(S);
end//
delimiter ;

select fex1() as OneMessage;

drop function if exists fex1a;
delimiter //
create function fex1a(InputS varchar(50)) returns varchar(50)
Begin
	Declare S varchar(50);
    Set S = InputS;
    Return(S);
end//
delimiter ;

select fex1a('I have something in here!') as MyMessage;

drop function if exists Sum2;
delimiter //
create function Sum2(x int, y int) returns int
Begin
	Declare s int;
    set s = x + y;
    Return(s);
end//
delimiter ;

select Sum2(3, 9) as 3Plus9;

drop function if exists STSum2;
delimiter //
create function STSum2(x int, y int) returns varchar(50)
Begin
	declare s int;
    declare st varchar(50);
    set s = x + y;
    set st = concat(x, ' + ', y, ' = ', s);
    return(st);
end//
delimiter ;

select STSum2(3, 9) as SumofTwo;

drop function if exists FTimeNow;
delimiter //
create function FTimeNow() returns varchar(150)
Begin
	declare st varchar(150);
    set st = concat(date_format(now(), '%m/%d/%Y'), ' ', date_format(now(), '%W, %M %D, %Y'));
    return (st);
end//
delimiter ;

select FTimeNow() as CurrentTime;

drop function if exists FEvenOdd;
delimiter //
create function FEvenOdd(n int) returns varchar(30)
begin
	declare s1, s2 varchar(30);
    if(n % 2 = 0) then set s1 = 'even';
		else set s1 = 'odd';
	end if;
    set s2 = concat(n, ' is ', s1);
    return(s2);
end//
delimiter ;

select FEvenOdd(10) as IntergerEO;
select FEvenOdd(121);

drop function if exists FEvenOddC;
delimiter //
create function FEvenOddC(n int) returns varchar(30)
begin
	declare s1, s2 varchar(30);
    case (n % 2) when 0 then set s1 = 'even';
		else set s1 = 'odd';
	end case;
    set s2 = concat(n, ' is ', s1);
    return(s2);
end//
delimiter ;

select FEvenOddC(10) as IntegerEOC;
select FEvenOddC(121);

drop function if exists FSumI;
delimiter //
create function FSumI(num int) returns int
begin
	declare i, s int;
    set i = 0, S = 0;
    while (i <= num) do
		set S = S + i;
        set i = i + 1;
	end while;
    return(S);
end//
delimiter ;

select FSumI(5) as SumPosIntegers0to5;

drop function if exists FSumE;
delimiter //
create function FSumE(num int) returns int
Begin
	declare n, SE int;
    set n = 0, SE = 0;
    while n < num do
		if(n % 2 = 0) then set SE = SE + n;
        end if;
        set n = n + 1;
	end while;
    return(SE);
end//
delimiter ;

select FSumE(5) as SumEvensBelow5;
select FSumE(10) as SumEvensBelow10;

drop function if exists FSums;
delimiter //
create function FSums(num int) returns decimal(20, 4)
begin
	declare i int;
    declare S decimal (20, 4);
    set i = 0, S = 0;
    while (i <= num) do
		set S = S + i*SQRT(i) + log(i + 1);
		set i = i + 1;
	end while;
    return(S);
end//
delimiter ;

select FSums(0) as SumValue;
select FSums(1) as SumValue;

drop function if exists FSumO;
delimiter //
create function FSumO(num int) returns int
begin
	declare n, SO int;
    set n = 0, SO = 0;
    while n < num do
		if(n % 2 = 1) then set SO = SO + n;
        end if;
        set n = n + 1;
	end while;
    return(SO);
end //
delimiter ;

select FSumO(5) as SumOddsBelow5;
select FSumO(10) as SumOddsBelow10;

drop function if exists Factorial;
delimiter //
create function Factorial(num int) returns int
begin
	declare i, fact int;
    set i = 1, fact = 1;
    while ( i <= num) do
		set fact = fact*i;
        set i = i + 1;
	end while;
    return(fact);
end//
delimiter ;

select Factorial(3) as Factorial3;
select Factorial(5);

drop function if exists FCom;
delimiter //
create function FCom(n int, r int) returns int
begin
	declare c, d int;
    if(n >= r and r>= 0)
		then set d = Factorial(r) * Factorial(n - r);
        set c = Factorial(n)/d;
        return(c);
	else return 1;
    end if;
end //
delimiter ;

select FCom(6, 1);
select FCom(6, 2);

drop function if exists FAvgSalary;
delimiter //
create function FAvgSalary() returns decimal(20, 2)
begin
	declare avgS decimal(10, 2);
    set avgS = 0;
    select AVG(Salary) into avgS from Employees;
    return(avgS);
end//
delimiter ;

select FAvgSalary();

drop function if exists FUpdates;
delimiter //
create function FUpdates(bonus decimal(20, 2), addDeduct int) returns varchar(20)
begin
	update IRAs set Balance = Balance + Bonus where balance < 300;
    update Employees set Deduction = Deduction + addDeduct where salary > 1500;
    return('Updates OK!');
end//
delimiter ;

select FUpdates(10, 5);
select * from Employees;
select * from IRAs;

drop function if exists FGetSalary;
delimiter //
create function FGetSalary(emp varchar(20)) returns varchar(50)
begin
	declare s decimal(10, 2);
    declare st varchar(50);
    set s = 0;
		if emp in (select LName from Employees) then
			select Salary into s from Employees where LName = emp;
            set st = concat('Salary of ', emp, ' is $', s);
				else set st = concat(emp, ' is not an employee');
		end if;
	return(st);
end//
delimiter ;

select FGetSalary('Tony') as EmpSalary;
select FGetSalary('Peterson') as EmpSalary;

drop function if exists FGetSalaryN;
delimiter //
create function FGetSalaryN(emp varchar(20)) returns decimal(10, 2)
begin
	declare s decimal(10, 2);
    set s = 0;
    if emp in (select LName from Employees) then
		select Salary into s from Employees where LName = emp;
        else set s = Null;
	end if;
    return(s);
end//
delimiter ;

select FGetSalaryN('Tony');
select FGetSalaryN('Peterson');

drop function if exists FTtotalBalance;
delimiter //
create function FTotalBalance(i int) returns decimal(10, 2)
begin
	declare s decimal(10, 2);
    set s = 0;
    if i in (select FK_IDN from IRAs) then
		select sum(balance) into s from IRAs where FK_IDN = i;
        else set s = NULL;
	end if;
	return(s);
end//
delimiter ;

select FTotalBalance(1);
select FTotalBalance(22);

drop function if exists FUpdates2;
delimiter //
create function FUpdates2(bonusSalary decimal(20, 2), subDeduct int) returns varchar(20)
begin
	update Employees set Salary = Salary + bonusSalary where salary <= 2000;
    update Employees set Deduction = Deduction - subDeduct where deduction >= 10;
    return('Updates OK!');
end//
delimiter ;

select FUpdates(1000, 5);
select * from Employees;
select * from IRAs;

delimiter //
create function subFromSq(x int, y int) returns int
Begin
	declare s int;
    set s = sqrt(x) - y;
    return(s);
end//
delimiter ;

select subFromSq(81, 2);

drop function if exists alg1;
delimiter //
create function alg1(num int) returns decimal(20, 4)
begin
	declare i int;
    declare j decimal (20, 5);
    set i = 0, j = 0;
    while (i <= num) do
		set j = j + (i*i) - sqrt(i);
		set i = i + 1;
	end while;
    return(j);
end//
delimiter ;

select alg1(5);

drop function if exists findDeduction;
delimiter //
create function findDeduction(emp varchar(20)) returns decimal(10, 2)
begin
	declare deduc decimal(10, 2);
    set deduc = 0;
    if emp in (select LName from Employees) then
		select Deduction into deduc from Employees where LName = emp;
        else set deduc = Null;
	end if;
    return(deduc);
end//
delimiter ;

select findDeduction('Tony') as EmpDeduc;