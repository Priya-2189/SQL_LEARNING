## SQL JOINS
/*
1.Inner Joins
2.Left Join
3.Right Join
4.Full Join
5.Natural Join
6.Cross Join
*/

use sql_practice;
CREATE TABLE StudentJoins (
    stud_id INT PRIMARY KEY,
    f_name VARCHAR(25) NOT NULL,
    l_name VARCHAR(25) NOT NULL,
    age INT,
    department_id INT
);
INSERT INTO StudentJoins VALUES
(1, 'Rahul', 'Sharma', 21, 101),
(2, 'Priya', 'Kumar', 22, 102),
(3, 'Arjun', 'Reddy', 20, 103),
(4, 'Sneha', 'Patel', 23, 101),
(5, 'Kiran', 'Varma', 21, NULL);
CREATE TABLE DepartmentJoins (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(25) NOT NULL
);
INSERT INTO DepartmentJoins VALUES
(101, 'CSE'),
(102, 'ECE'),
(103, 'IT'),
(104, 'EEE');
SELECT * FROM StudentJoins;

SELECT * FROM DepartmentJoins;
-- Inner Join
select s.stud_id ,s.f_name from StudentJoins s inner join DepartmentJoins  d on s.department_id=d.department_id;
-- Left Join
select s.stud_id ,s.f_name from StudentJoins s left join DepartmentJoins  d on s.department_id=d.department_id;
-- Rigth Join
select s.stud_id ,s.f_name from StudentJoins s right join DepartmentJoins  d on s.department_id=d.department_id;
-- Full Outer join
select stud_id ,s.f_name from StudentJoins s left join DepartmentJoins  d on s.department_id=d.department_id
union
select s.stud_id ,s.f_name from StudentJoins s right join DepartmentJoins  d on s.department_id=d.department_id;

-- cross join
select s.stud_id ,s.f_name from StudentJoins s cross join DepartmentJoins ;


-- Natural join
select * from StudentJoins s natural join DepartmentJoins  ;



