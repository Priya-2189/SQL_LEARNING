/*SQL Constraints-SQL Constraints
SQL constraints are used to specify any rules for the records in a table.
Constraints can be used to limit the type of data that can go into a table.
It ensures the accuracy and reliability of the records in the table, and
if there is any violation between the constraint and the record action,
the action is aborted. Constraints can be column level or table level.
Column level constraints apply to a column, and table-level constraints
apply to the whole table.

1. Not Null
2. Unique
3. Primary Key
4. Foreign Key
5. Check
6. Default
7. Index
*/
-- Not Null
use sql_practice;
create table student(
id int not null,first_name varchar(25)not null,last_name varchar(25)not null,age int);
desc student;
alter table student modify age int not null;

create table  person(id int not null,first_name varchar(24)not null,age int not null,unique(id));
drop table person;
desc person;
-- insert into person value(1,'priya',21);
 -- insert into person value(2,'priya',21);
-- insert into person value(1,'pasha',24);
alter table person add unique(first_name);
alter table person  add last_name varchar(25) unique ;
alter table person add constraint un_person unique(age,last_name);
alter table person drop index un_person;
-- Primary Key
drop table person1;
create table person1(id int not null, fist_name varchar(25) not null,last_name varchar(25) 
,constraint pk_person primary key(id,last_name)
);

desc person1;
alter table person1 drop primary key;
alter table person1 add primary key(id);



-- Foreign Key
show tables;


create table student( id int not null, f_name varchar(45) not null, l_name varchar(45)not null ,age int,salary int,primary key(id));
desc student;
create table department(id int not null, department_id int not null,
dep_name varchar(56)not null,primary key(department_id),
constraint fk_stud_dep foreign key(id) references student(id)
);
-- method 2
alter table department add foreign key(id)references student(id);
desc department;


create table  CheckConstarint(id int not null,first_name varchar(24)not null,
last_name varchar(50) not null,age int not null,salary int ,primary key(id) ,check(salary<50000));

INSERT INTO CheckConstarint
(id, first_name, last_name, age, salary)
VALUES
(1, 'Rahul', 'Sharma', 22, 25000);

INSERT INTO CheckConstarint
(id, first_name, last_name, age, salary)
VALUES
(2, 'Priya', 'Reddy', 23, 35000);

INSERT INTO CheckConstarint
(id, first_name, last_name, age, salary)
VALUES
(3, 'Arjun', 'Kumar', 24, 45000);

INSERT INTO CheckConstarint
(id, first_name, last_name, age, salary)
VALUES
(4, 'Sneha', 'Patel', 21, 30000);

INSERT INTO CheckConstarint
(id, first_name, last_name, age, salary)
VALUES
(5, 'Kiran', 'Rao', 25, 49000);
select *from CheckConstarint;
-- Default
create table DefaultConstraint(id int not null,first_name varchar(24)not null,
last_name varchar(50) not null,city_name varchar(30)default 'Bangalore');
select city_name from DefaultConstraint;
alter table DefaultConstraint
alter  city_name drop default;
desc DefaultConstraint;





















