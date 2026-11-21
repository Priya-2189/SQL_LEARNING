create database sql_practices;
use sql_practices;
show tables;

CREATE TABLE DEPARTMENT
(
    DEPT_ID       INT PRIMARY KEY
  , DEPT_NAME     VARCHAR(100) NOT NULL
  , LOCATION      VARCHAR(100)
);
INSERT INTO DEPARTMENT
(DEPT_ID, DEPT_NAME, LOCATION)
VALUES
(10, 'HR', 'Hyderabad'),
(20, 'IT', 'Bangalore'),
(30, 'Finance', 'Chennai'),
(40, 'Sales', 'Mumbai'),
(50, 'Marketing', 'Pune');
INSERT INTO DEPARTMENT
(DEPT_ID, DEPT_NAME, LOCATION)
VALUES
(60, 'Operations', 'Delhi'),
(70, 'Research', 'Pune'),
(80, 'Legal', 'Hyderabad');
CREATE TABLE EMPLOYEE
(
    EMP_ID          INT PRIMARY KEY
  , FIRST_NAME      VARCHAR(100) NOT NULL
  , LAST_NAME       VARCHAR(100) NOT NULL
  , EMAIL           VARCHAR(100) UNIQUE
  , GENDER          VARCHAR(10)
  , SALARY          DECIMAL(10,2)
  , HIRE_DATE       DATE
  , JOB             VARCHAR(100)
  , DEPT_ID         INT
  , DEPT_NAME       VARCHAR(100)
  , MANAGER_ID      INT

  , CONSTRAINT CH_EMPLOYEE_GENDER
        CHECK (GENDER IN ('M', 'F'))

  , CONSTRAINT CH_EMPLOYEE_SALARY
        CHECK (SALARY > 0)

  , CONSTRAINT FK_EMPLOYEE_DEPARTMENT
        FOREIGN KEY (DEPT_ID)
        REFERENCES DEPARTMENT(DEPT_ID)
);
INSERT INTO EMPLOYEE
(EMP_ID, FIRST_NAME, LAST_NAME, EMAIL, GENDER, SALARY, HIRE_DATE, JOB, DEPT_ID, DEPT_NAME, MANAGER_ID)
VALUES

(101, 'Rahul', 'Sharma', 'rahul@gmail.com', 'M', 50000, '2022-01-15', 'Developer', 20, 'IT', 105),

(102, 'Priya', 'Reddy', 'priya@gmail.com', 'F', 60000, '2021-03-20', 'Analyst', 30, 'Finance', 106),

(103, 'Kiran', 'Kumar', 'kiran@gmail.com', 'M', 45000, '2023-06-10', 'Sales Executive', 40, 'Sales', 108),

(104, 'Anjali', 'Rao', 'anjali@gmail.com', 'F', 70000, '2020-08-25', 'HR Manager', 10, 'HR', 109),

(105, 'Arjun', 'Varma', 'arjun@gmail.com', 'M', 80000, '2019-11-12', 'IT Manager', 20, 'IT', NULL),

(106, 'Sneha', 'Devi', 'sneha@gmail.com', 'F', 90000, '2018-04-05', 'Finance Manager', 30, 'Finance', NULL),

(107, 'Vikram', 'Reddy', 'vikram@gmail.com', 'M', 55000, '2022-09-18', 'Developer', 20, 'IT', 105),

(108, 'Meena', 'Kumari', 'meena@gmail.com', 'F', 65000, '2021-12-01', 'Sales Manager', 40, 'Sales', NULL),

(109, 'Sai', 'Krishna', 'sai@gmail.com', 'M', 75000, '2019-07-22', 'HR Director', NULL, NULL, NULL),

(110, 'Divya', 'Sri', 'divya@gmail.com', 'F', 40000, '2024-02-14', 'Marketing Executive', 50, 'Marketing', 111),

(111, 'Naveen', 'Babu', 'naveen@gmail.com', 'M', 58000, '2022-05-30', 'Marketing Manager', 50, 'Marketing', NULL),

(112, 'Pooja', 'Singh', 'pooja@gmail.com', 'F', 48000, '2023-10-10', 'Developer', 20, 'IT', 105);



CREATE TABLE PRODUCT_SALES
(
    STORE_ID      INT,
    STORE_NAME    VARCHAR(50),
    PRODUCT_NAME  VARCHAR(50),
    QUANTITY      INT,
    PRICE         INT
);



INSERT INTO PRODUCT_SALES
(STORE_ID, STORE_NAME, PRODUCT_NAME, QUANTITY, PRICE)
VALUES
(1, 'Apple Store 1', 'iPhone 13 Pro', 1, 1000),
(1, 'Apple Store 1', 'MacBook Pro 14', 3, 6000),
(1, 'Apple Store 1', 'AirPods Pro', 2, 500),
(2, 'Apple Store 2', 'iPhone 13 Pro', 2, 2000),
(3, 'Apple Store 3', 'iPhone 12 Pro', 3, 1500),
(3, 'Apple Store 3', 'MacBook Pro 14', 1, 2000);



select id,first_name from Students where(dept_id,salary)in(
select dept_id,max(salary) from Students group by dept_id);
select *from employee;
-- Employee who's salry is greater than Average salary of all employee
select employee.emp_id,concat(first_name, ' ',last_name)as Emp_name from employee where 
salary >(
select avg(salary)from employee);
## Scaler subquery
-- it always return 1 row and 1 column
select employee.emp_id,concat(first_name, ' ',last_name)as Emp_name from employee where 
salary >(
select avg(salary)from employee);
## Multi row SubQuery
--  subquery which return only 1 column and Multiple rows
-- Q1 find employee who earns highest salary in each department

SELECT *
FROM employee
WHERE (dept_id, salary) IN (
    SELECT dept_id, MAX(salary)
    FROM employee
    GROUP BY dept_id
);
-- find department who have any employees

select *from employee;
SELECT *
FROM DEPARTMENT
WHERE DEPT_NAME NOT IN (
    SELECT DISTINCT DEPT_NAME
    FROM EMPLOYEE
    WHERE DEPT_NAME IS NOT NULL
);
## Corelated SubQuery
-- A subqery which is related to outer query
-- find the employees in each dep who earns more than 
-- the average salary in that department
select distinct emp_id,dept_id,salary
from employee e where salary >(
select avg(salary) from employee  WHERE dept_id = e.dept_id
);
select -- avg(salary)
emp_id,
salary
 from employee;
update employee set dept_id=10 where emp_id=109;

-- Subquery inside a subquery
-- find stores who's sales where better than the average sales accross all stroes
-- find the total sales for each store
-- find avg sales for all stores
-- compare 1 &2

select -- avg(price)
store_name,price
from Product_sales;

select store_name,sum(price)as total_sales from product_sales group by store_name
having sum(price)>(
select avg(total_sales) from (
select sum(price) as total_sales from product_sales group by store_name)as t);


## with caluse

WITH store_sales AS (
    SELECT store_name, SUM(price) AS total_sales
    FROM product_sales
    GROUP BY store_name
)
SELECT store_name, total_sales
FROM store_sales
WHERE total_sales > (
    SELECT AVG(total_sales)
    FROM store_sales
);

-- we can use the subquery in 
-- select
-- from
-- where
-- having
-- using a subquery in select clause
-- find all the employee details and add remarks to 
-- those employees who earn more than the average pay

select emp_id
,(case when salary>(select avg(salary)from employee)
then 'Higher than average'
else null
end
)as remarks
from employee;


-- Having
-- Find the stores who have sold more units
-- than the average units sold by all stores.
select*from product_sales;
select store_name,sum(quantity) from product_sales 
group by store_name having sum(quantity) >(
select avg(quantity) from product_sales
 );
 -- insert
 -- Question: Insert data into the employee history table. 
 -- Make sure not to insert duplicate records.
 
 
CREATE TABLE EMPLOYEE_HISTORY
(
    EMP_ID     INT PRIMARY KEY,
    EMP_NAME   VARCHAR(50),
    DEPT_NAME  VARCHAR(50),
    SALARY     INT,
    LOCATION   VARCHAR(100)
);
insert into employee_history select e.emp_id,e.first_name,d.dept_name
,e.salary,d.location
from employee e join department d on d.dept_name=e.dept_name
where not exists (select 1 from employee_history eh where
 eh.emp_id=e.emp_id);

-- UPDATE
/* QUESTION: Give 10% increment to all employees in Bangalore location
based on the maximum salary earned by an emp in each dept.
Only consider employees in employee_history table. */
 


update employee e set salary =(select max(salary)*10.7 from employee_history eh 
where eh.dept_name=e.dept_name) where e.dept_name in(select dept_name
from department where location='Bangalore')
and e.emp_id in(select emp_id from employee_history);

select *from department;
select *from employee;
select *from employee_history;

-- delete
/* delete all department who do not have any employee*/

DELETE FROM department
WHERE NOT EXISTS (
    SELECT 1
    FROM employee e
    WHERE e.dept_name = department.dept_name
);