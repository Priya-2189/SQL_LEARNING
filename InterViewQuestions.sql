/*
Create a employee table with reqired fields
1.empid
2.first_name3.alter
3.last_name
4.salary
5.joining_date
6.department
 create a Bonus table 
 empid foreign key
 bonusdate
 bonusamount
 
 create employee designation
 empid foreignkey
 designation_name 
 designation_date
 */
 use sql_practice;
 show tables;
 desc Employee;
 create table  Employee(
 emp_id int primary key auto_increment,
 first_name varchar(50) not null,
 last_name varchar(50) not null,
 salary int (15),
 joining_date datetime,
 dep_name varchar(25)
 );
 create table Bonus
 ( 
    emp_id int primary key,
    bonus_amt int,
    bonus_date datetime,
    foreign key (emp_id)references Employee(emp_id)
 );
 create table emp_desig(
 emp_id int primary key,
 emp_desig_name varchar(50),
 emp_desig_date datetime,
 foreign key(emp_id)references Employee(emp_id)
 on delete cascade
 );
 
INSERT INTO Employee
VALUES
(0001, 'Krish', 'Naik', 50000, '14-12-11 09.00.00', 'Development'),
(0002, 'Sudhanshu', 'Kumar', 60000, '14-12-11 09.00.00', 'Development'),
(0003, 'Sanket', 'Kumar', 70000, '14-12-12 09.00.00', 'HR'),
(0004, 'Darius', 'Bengali', 70000, '14-12-13 09.00.00', 'HR'),
(0005, 'Satish', 'Bhansal', 30000, '15-10-21 09.00.00', 'Accountant'),
(0006, 'Shaktiman', 'Hero', 50000, '15-10-15 09.00.00', 'Accountant');

INSERT INTO Bonus (emp_id, bonus_amt, bonus_date)
VALUES
(1, 5000, '2016-03-12'),
(2, 5000, '2016-03-13'),
(3, 5000, '2017-03-15'),
(1, 5000, '2018-03-17'),
(4, 3500, '2018-03-19'),
(5, 7000, '2016-03-20'),
(1, 8000, '2020-03-21');
INSERT INTO emp_desig
(emp_id, emp_desig_name, emp_desig_date)
VALUES
(1, 'Manager', '2016-02-05'),
(2, 'Executive', '2016-06-11'),
(3, 'Executive', '2016-06-11');
 select *from Employee;
 select *from Bonus;
  select *from  emp_desig;

 ## example for commit,rollback,savepoint,savetransaction
 START TRANSACTION;

UPDATE Employee
SET salary = 55000
WHERE emp_id = 1;

SELECT * FROM Employee;
COMMIT;
START TRANSACTION;

UPDATE Employee
SET salary = 70000
WHERE emp_id = 2;
SELECT * FROM Employee;
ROLLBACK;
select *from Employee;

#SAVEPOINT
START TRANSACTION;

UPDATE Employee
SET salary = 60000
WHERE emp_id = 1;

SAVEPOINT S1;

UPDATE Employee
SET salary = 70000
WHERE emp_id = 2;

RELEASE SAVEPOINT S1;

COMMIT;
