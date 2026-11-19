## WILDCARDS and LIKE
-- % = any # characters, _ = one character

-- Find any client's who are an LLC
use sql_practice2;
select *from client where client_name LIKE '%LLC';# end
select *from branch_supplier where supplier_name LIKE '%Labels%' ;
select *from employee where  birth_day Like '____-10';
-- find any client who are schools
select *from client where client_name Like'%school%';
