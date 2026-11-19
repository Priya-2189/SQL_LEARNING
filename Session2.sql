/* Tutorial 3 - Mysql
SQL Null Values
SQL update Statement
SQL Delete Statement
SQL Alter Table
 --Add column in existing Column
 --Modify/alter Column
 --Alter Table-Drop column
*/
show databases;
use sql_practice;
show tables;
select *from customer_info;
Alter table customer_info add salary  integer;
update customer_info set salary =50000 where id =1;

insert  into customer_info  value(3,'chandu','vangala',NULL);
select *from customer_info where salary is NULL;

update customer_info set salary =50000 where id =2;
delete from customer_info where id is NULL;
alter table customer_info  add email varchar(30);
update customer_info set email ='Priyanka@gmail.com' where id =2;

update customer_info set email ='Pasha@gmail.com' where id =1;

alter table customer_info add dob date;

alter table customer_info modify dob year;
desc customer_info;
alter table customer_info drop column email;
update customer_info set dob ='2026' where id=1;








































