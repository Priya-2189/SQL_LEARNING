show databases;
use sql_practice2;
-- find names of all employees who have 
-- sold over 30,000 to single client
select employee.emp_id,employee.first_name,employee.last_name 
from  employee where emp_id In(
select Works_with.emp_id from Works_with where Works_with.total_sales>30000);
-- find all clients who are handled by branch 
-- that Michael scott manages
-- assume you Michael's ID
show tables;
select *from employee;
select *from  client;
select *from  branch;
select client.client_id,client.client_name from client where client.branch_id In(
select branch.branch_id from branch where branch.mgr_id=102);

 -- Find all clients who are handles by the branch that Michael Scott manages
 -- Assume you DONT'T know Michael's ID
 
select client.client_id,client.client_name from client where client.branch_id=(select branch.branch_id from branch where branch.mgr_id =(select employee.emp_id from employee
 where employee.first_name='Michael' and employee.last_name='Scott'));
 -- Find the names of employees who work with clients handled by the scranton branch
 
 
 select employee.first_name,employee.emp_id from employee where employee.emp_id IN (
                         SELECT works_with.emp_id
                         FROM works_with
                         )
AND employee.branch_id = 2;
 -- Find the names of all clients who have spent more than 100,000 dollars
 select client.client_id,client.client_name from client where client.client_id IN(
 select works_with.client_id from works_with where total_sales>100000);
 select *from works_with;