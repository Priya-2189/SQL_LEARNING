# Session1
/* 
  1.SQL Create DataBases;
  2.SQL Drop databases;
  3.SQL Create Table;
  4.SQL Insert Into Table
  5.SQL DROP Table;
*/
show databases;
create database sql_practice;
use sql_practice;
#creating tables in database
create table customer_info(
  id int primary key,
  first_name varchar(100),
  last_name varchar(10)
);
show tables;
select *from customer_info;
-- Inserting the values into table;
insert into customer_info values(1,'priyanka','vangala');
insert into customer_info(id,first_name,last_name)values(2,'Pasha','shaik');
drop table customer_info;
show tables;
drop table  customer_info;
drop database sql_practice;




