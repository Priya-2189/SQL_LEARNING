use sql_practice;
select *from Employee;
select *from bonus;
select *from emp_desig;
## Easy SQL Queries
/*1. Write an SQL query to retrieve all details from the Employee table 
where the first name starts with 'd'.*/

select *from Employee where first_name Like '%h'; ##ends with
select *from Employee where first_name Like 'd%'; ##starts with

/*
2. Write an SQL query to print all details of the employees
 whose salary is between 10000 and 35000*/
 select concat(first_name,' ',last_name)as emp_name ,salary from employee where emp_id in(
  select emp_id from  Employee where salary between 10000 and 350000);
  
  
 select *from  Employee where salary between 10000 and 350000;
 
 /*
 Easy SQL Queries
3. Write an SQL query to retrieve details of the employees who have joined on a date.
*/
select *from Employee  where  year(joining_date )=2014  and month(joining_date)=12;

/*
4. Write an SQL query to fetch the number of employees in every department.
Intermediate SQL Queries*/
select dep_name ,count(*) as count from employee group by dep_name;
/*
5. Write an SQL query to print details of the employees who are also Executives.
*/
select *from emp_desgi;
select *from  Employee e inner join emp_desig d on e.emp_id=d.emp_id where emp_desig_name='Executive';

/*6. Write an SQL query to clone a new table from another table.*/
create table clone_emp like Employee;
select *from clone_emp;
desc clone_emp;


 /*
 7.SQL query to show top n salary of Employee
 */
 select *from Employee order by salary desc limit 4;
 # SQL query to determine the 4 th highest salary
 select salary from Employee order by salary desc limit 3,1;
 #Assignment 
 #SQL query to determine the 6 th heighest salary without using limit;
