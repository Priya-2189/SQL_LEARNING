-- find all branches and the names of their managers
show databases;
use sql_practice2;
show tables;
select *from branch;
select *from employee;
##Inner Join
select e.emp_id,e.first_name,b.branch_name, b.mgr_id,
b.mgr_start_date from employee e inner join  branch b on e.emp_id=b.mgr_id; 
## lEFT JOIN
select e.emp_id,e.first_name,b.branch_name, b.mgr_id,
b.mgr_start_date from employee e LEFT join  branch b on e.emp_id=b.mgr_id; 
#RIGHT  join
select e.emp_id,e.first_name,b.branch_name, b.mgr_id,
b.mgr_start_date from employee e Right join  branch b on e.emp_id=b.mgr_id; 
INSERT INTO branch VALUES(4, "Buffalo", NULL, NULL);




