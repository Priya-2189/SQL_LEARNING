/*

View is a virtual table based on the esult set of an SQL query,inner join works
Views doest not  support for the tables which are frequently modifying like 
aggerigation,joins, update statments,group by ,having ,subqueries  not work etc
*/
use sql_practice;
create table StudentViews(
stud_id int auto_increment,
f_name varchar(25)not null,
l_name varchar(25)not null,
age int,
primary key(stud_id)
);

INSERT INTO StudentViews(f_name, l_name, age)
VALUES
('Rahul', 'Sharma', 21),
('Priya', 'Kumar', 22),
('Arjun', 'Reddy', 20),
('Sneha', 'Patel', 23),
('Kiran', 'Varma', 21);
create table departViews(
stud_id int auto_increment,
department_name varchar(25) not null ,foreign key (stud_id )references StudentViews(stud_id)
);
desc departViews;

INSERT INTO departViews (stud_id, department_name)
VALUES
(1, 'CSE'),
(2, 'ECE'),
(3, 'IT'),
(4, 'EEE'),
(5, 'MECH');
select *from departViews;
select f_name,l_name age,department_name from StudentViews inner join departViews using(stud_id);
select f_name,l_name age,department_name from StudentViews e inner join departViews d on e.stud_id=d.stud_id;
-- View
create view student_view as
select f_name,l_name age,department_name from StudentViews inner join departViews using(stud_id);
select *from student_view;