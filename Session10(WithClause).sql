-- With clause is CTE common table  Experssion
-- fetch employee who earns more than average salary of all employee
use sql_practices;

with average_salary(avg_sal) as
(select avg(salary)from employee)
select *from employee e ,average_salary av   where e.salary> av.avg_sal;
SELECT * FROM product_sales;

-- Find stores whose sales were better than
-- the average sales across all stores.
with store_sales as(
select store_name,sum(price)as total_sales from  product_sales
group by store_name
),
average_sales as(
select avg(total_sales)as avg_sales from store_sales
)
select ss.store_name,ss.total_sales from store_sales ss ,average_sales ag where ss.total_sales>ag.
avg_sales;

