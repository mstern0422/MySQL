drop database if exists DBEx2;
create database DBEx2;
show databases;
use DBEx2;
show tables;

show procedure status;
show function status;
show triggers;
show procedure status where db = 'dbex2';
show function status where db = 'dbex2';
show triggers in dbex2;

drop table if exists Employees;
create table Employees(
LName varchar(12) NOT NULL,
BirthDay date NOT NULL,
IDN int NOT NULL PRIMARY KEY,
Salary Decimal(20,2) NULL DEFAULT 0 ,
Deduction decimal(20, 2) NULL DEFAULT 0 );

describe Employees;
insert into Employees values ('Peter', '1986-9-6', 1, 1000, 10), ('Mary', '1996-9-6', 12, 2000,
0), ('Tony', '1989-7-9', 22, 4000, 32),
('Mike', '1999-11-12', 17, 4000, 10), ('John', '1980-3-2', 93, null, null);

select * from Employees;

drop table if exists IRAs;
create table IRAs(
FK_IDN int NOT NULL, 
IRA_acct varchar(12),
Balance decimal(20, 2),
FOREIGN KEY (FK_IDN) REFERENCES Employees(IDN));

select * from iras;
insert into IRAs values(1, 'A1', 100), (22, 'A2', 200), (22, 'A3', 400), (93, 'A4', 500);

select * from iras;
drop table if exists AddressCity;

create table AddressCity(
FK_IDN int NOT NULL, 
CompanyCity varchar(22),
HomeCity varchar(22),
FOREIGN KEY (FK_IDN) REFERENCES Employees(IDN));

select * from addresscity;
insert into addresscity values (1, 'Saint Louis', 'Saint Louis'), (12, 'Saint Louis',
'Chesterfield'), (22, 'Chesterfield', 'Saint Louis'), (93, 'Chesterfield', 'Chesterfield'), (17, 'Fenton',
'Fenton');

select * from addresscity;

drop procedure if exists pex1;
DELIMITER //
create procedure pex1()
Begin
	select 'This is a procedure' as Procedure_example1;
End //
DELIMITER ;
call pex1();

delimiter //
create procedure add2(x int, y int)
Begin
	declare s int;
    set s = x + y;
    select concat(x, ' + ', y, ' = ', s) as addition;
end //
delimiter ;
call add2(3,9);
call add2(-7, 86);

delimiter //
create procedure TimeNow()
Begin
	select now() as CurrentTime,
    date_format(now(), '%m/%d/%Y') as NameForm1,
    date_format(now(), '%W, %M %D, %Y') as NameForm2;
end //
delimiter ;
call TimeNow();

delimiter //
create procedure EvenOdd(n int)
Begin
	declare s varchar(12);
    if(n % 2 = 0) then set s = 'even';
		else set s = 'odd';
	end if;
    Select concat(n, ' is ', s) as IntegerEO;
end //
delimiter ;

call EvenOdd(10);
call EvenOdd(121);

delimiter //
create procedure EvenOddC(n int)
Begin
	Declare s varchar(12);
    case (n % 2) when 0 then set s = 'even';
		else set s = 'odd';
	end case;
    select concat(n, ' is ', s) as IntegerEOC;
end //
delimiter ;

call EvenOddC(10);
call EvenOddC(121);

drop procedure if exists SumEO;
delimiter //
create procedure SumEO(num int)
Begin
	Declare n, SE, SO int;
    set n = 0, SE = 0, SO = 0;
    while n<num do
		if (n % 2 = 0) then set SE = SE + n;
			else set SO = SO + n;
		end if;
	set n = n + 1;
	end while;
    select concat('Sum of positive Evens below ', num, ' is: ', SE) as SumEvens, 
    concat('Sum of positive Odds below ', num, ' is: ', SO) as SumOdds;
end //
delimiter ;
call SumEO(5);
call SumEO(10);
call SumEO(-20);

delimiter //
create procedure SumEOc(num int)
Begin
	Declare n, SE, SO int;
    set n = 0, SE = 0, SO = 0;
    while n<num do
		case (n % 2) when 0 then set SE = SE + n;
			else set SO = SO + n;
		end case;
        set n = n + 1;
	end while;
    select concat('Sum of positive Evens below ', num, ' is: ', SE) as SumEvens, 
    concat('Sum of positive Odds below ', num, ' is: ', SO) as SumOdds;
end //
delimiter ;
call SumEOc(5);
call SumEOc(10);
call SumEOc(-20);

delimiter //
create procedure PF(num int)
Begin
	declare i int;
    declare s decimal(20, 4);
    set i = 0, S = 0;
    while i<= num do
		set S = S + i*SQRT(i);
        set i = i + 1;
	end while;
    select concat('F(' ,num, ') = ', S) as SumValue;
end //
delimiter ;

call PF(0);
call PF(1);
call PF(5);
call PF(-5);

delimiter //
create procedure SumEOrp(num int)
Begin
	declare n, SE, SO int;
    set n = 0, SE = 0, SO = 0;
    if num > 0 then
		Repeat set n = n + 1;
			if(n % 2 = 0) then set SE = SE + n;
            else set SO = SO + n;
            end if;
		until n = num - 1 end repeat;
	end if;
    select concat('Sum of positive Even below ', num, ' is: ', SE) as SumEvens,
    concat('Sum of positive Odds below ', num, ' is: ', SO) as SumOdds;
end //
delimiter ;
call SumEorp(5);
call SumEOrp(10);
call SumEOrp(-20);

delimiter //
create procedure PFactorial(num int)
Begin
	declare i, Fact int;
    set i = 1, Fact = 1;
    while i <= num do
		set fact = fact * i;
        set i = i + 1;
	end while;
    select concat(num, ' != ', fact) as Factorial;
end //
delimiter ;
call PFactorial(3);
call PFactorial(5);

delimiter //
create procedure Totals()
Begin
	declare MaxBalance, TotalBalance decimal(10, 2);
    declare Num_Accts int;
    select max(balance), sum(balance), count(ira_acct) into MaxBalance, TotalBalance, Num_Accts from IRAs;
    select concat('Largest IRA Balance: $', MaxBalance) as message1, 
    concat('Sum of all IRA Balance = $', TotalBalance) as message2, Num_accts as 'Number of IRA accounts';
end //
delimiter ;
call Totals();

select * from Employees;

delimiter //
create procedure Updates(Bonus decimal(20,2), addDeduction int)
Begin
	update IRAs set balance = balance + Bonus where balance < 300;
    update Employees set Deduction = deduction + addDeduction where Salary > 1500;
end //
delimiter ;
call Updates(10, 5);

select * from Employees;

delimiter //
create procedure GetSalary(emp varchar(20))
Begin
	declare s decimal(10, 2);
    set s = 0;
    if emp in (select LName from Employees) then
		select Salary into s from Employees where LName = emp;
        select Concat('Salary of ', emp, ' is $', s) as EmpSalary;
	else select Concat(emp, ' is not an employee') as NotFound;
    end if;
end //
delimiter ;
call GetSalary('Tony');
call GetSalary('Peterson');

delimiter //
create procedure TotalBalance(I int)
Begin
	declare s decimal(10, 2);
    set s = 0;
    if I in (select FK_IDN from IRAs) then
		select sum(balance) into s from IRAs where FK_IDN = i;
        select concat('Total Balance of IDN ', i, ' os. $', s) as Total_IRA_Balance;
	else select concat(i, ' does not have an account') as NotFound;
    end if;
end //
delimiter ;
call TotalBalance(1);
call TotalBalance(22);
call TotalBalance(122);

drop procedure if exists EmployeeCity;
delimiter //
create procedure EmployeeCity(I int)
Begin
	declare h varchar(22);
    if I in (select FK_IDN from addresscity) then
		select HomeCity into h from addresscity where FK_IDN = i;
        select concat('Employee homecity is ', h) as EmployeeHomeCity;
	else select concat(i, ' does not have an account') as NotFound;
    end if;
end //
delimiter ;
call EmployeeCity(1);

delimiter //
create procedure subtractSquare(i int, j int)
Begin
	declare squared int;
    set squared = i * i;
    select concat('Result: ', squared - j) as result;
end //
delimiter ;
call subtractSquare(10, 5);

drop procedure if exists summation;

delimiter //
create procedure summation(num int)
Begin
	declare i int;
    declare r decimal(20, 5);
    set i = 0, r = 0;
    while i<= num do
		set r = r + ((i * i) - SQRT(i));
        set i = i + 1;
	end while;
    select concat('G(' ,num, ') = ', r) as SumValue;
end //
delimiter ;
call summation(15);

delimiter //
create procedure findDeduction(lastname varchar(20))
Begin
	declare deduct int;
    if lastname in (select Lname from employees) then
		select deduction into deduct from employees where LName = lastname;
        select concat(lastname, 's deduction is ', deduct) as EmployeeDeduction;
	else select concat(i, ' does not have an account') as NotFound;
    end if;
end //
delimiter ;
call findDeduction('Peter');