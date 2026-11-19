#UNION
-- Find a list of employee and branch name
use sql_practice2;

select first_name from employee
union
select branch_name from branch
union 
select client_name from client;
-- find a list of all clients & branch suppliers names
select client_name ,branch_id from client 
union 
select supplier_name,branch_id from branch_supplier;
-- find a list of all money spent or earned by the company
select salary from employee union select total_sales from works_with;