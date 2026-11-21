use sql_practices;
select *from employee;
select dept_name,max(salary)as max_salary from employee group by dept_name;

select e.emp_id,e.dept_name,max(salary) over(partition by dept_name)as max_salary from employee e ;

-- row number,rank,dense_rank,lead and lag

-- ROW NUMBER
SELECT emp_id, first_name, salary,
       ROW_NUMBER() OVER (ORDER BY salary DESC) AS row_num
FROM employee;
select e.emp_id,row_number() over(partition by dept_name)as max_salary from employee e ;
-- Rank()
select e.dept_name,e.salary,e.emp_id,rank() over(partition by dept_name Order by salary desc )as max_salary from employee e  
order by salary  desc limit 3;




select e.emp_id,rank() over(partition by dept_name)as max_salary from employee e ;

SELECT emp_id, first_name, salary,
       rank () OVER (ORDER BY salary DESC) AS row_num
FROM employee;

-- DENSE_RANK()
SELECT emp_id, first_name, salary,
      dense_rank () OVER (ORDER BY salary DESC) AS row_num
FROM employee;
-- Lead()
SELECT emp_id, first_name, salary,
       LEAD(salary) OVER (ORDER BY emp_id) AS next_salary
FROM employee;
-- lag()
SELECT emp_id, first_name, salary,
       LAG(salary,2,0) OVER (ORDER BY emp_id) AS previous_salary
FROM employee;

