use sql_practices;
CREATE TABLE product (
    product_category VARCHAR(255),
    brand VARCHAR(255),
    product_name VARCHAR(255),
    price INTEGER
);

INSERT INTO product
(product_category, brand, product_name, price)
VALUES
('Phone', 'Apple', 'iPhone 12 Pro Max', 1300),
('Phone', 'Apple', 'iPhone 12 Pro', 1100),
('Phone', 'Apple', 'iPhone 12', 1000),
('Phone', 'Samsung', 'Galaxy Z Fold 3', 1800),
('Phone', 'Samsung', 'Galaxy Z Flip 3', 1000),
('Phone', 'Samsung', 'Galaxy S21', 900),
('Laptop', 'Apple', 'MacBook Pro', 2500),
('Laptop', 'Apple', 'MacBook Air', 1200),
('Laptop', 'Dell', 'XPS 15', 2000),
('Laptop', 'Dell', 'Inspiron 15', 900),
('Tablet', 'Apple', 'iPad Pro', 1100),
('Tablet', 'Apple', 'iPad Air', 600),
('Tablet', 'Samsung', 'Galaxy Tab S8', 900),
('Tablet', 'Samsung', 'Galaxy Tab A8', 300);


-- first value
-- write a sql query display the mosta expensive product under each category (corresponding to each records)
select *,first_value(product_name) over(partition by product_category order by price desc) most_expensive_product from  product;


--- last value
select *,last_value(product_name) over(partition by product_category order 
by price ) least_expensive_product from  product;

-- frame clause
select *,last_value(product_name) over(partition by product_category order 
by price desc
 range between unbounded preceding and   unbounded following -- current row -- unbounded following
) least_expensive_product from  product;

select *,last_value(product_name) over(partition by product_category order 
by price desc
rows between unbounded preceding and    unbounded following  -- current row   --
) least_expensive_product from  product;

select *from product;
-- Alternative to write the entire query 



select *,last_value(product_name) over w 
least_expensive_product from  product
window w as (partition by product_category order 
by price desc
rows between unbounded preceding and    unbounded following  -- current row   --
);
-- Nth Value
-- write query to display the second  most expensive product under each category

select *,first_value(product_name) over w least_expensive_product ,last_value(product_name) over w least_expensive_product ,
nth_value(product_name,2) over w as second_most_expensive from  product
window w as (partition by product_category order 
by price desc
range between unbounded preceding and    unbounded following  -- current row   --
);

-- NTILE
-- Write a query to segregate all the expensive phones, mid range phones and the cheaper phones.
select product_name,
case when x.buckets =1 then 'Expensive Phones'
     when x.buckets =2 then 'Mid range Phones'
     when x.buckets =3 then 'Cheaper Phones' End phone_category
from
(
select *,ntile(3)over (order by price desc) 
as buckets from product where product_category='phone')x;


-- cum_dict
select product_name,concat(cume_dist_percentage , '%') as cume_dist_percentage
from(
SELECT *,
       CUME_DIST() OVER ( partition by product_name ORDER BY price DESC) AS cume_distribution,
       ROUND(
           CUME_DIST() OVER (ORDER BY price DESC) * 100,
           2) AS cume_dist_percentage
FROM product )x  where x.cume_dist_percentage <= 30 ORDER BY product_category, price DESC;
-- normal cust_dist
SELECT product_name, price,
       CUME_DIST() OVER (ORDER BY price DESC) AS cum_dist
FROM product;
-- Percent Rank
-- PERCENT_RANK (relative rank of the current row / Percentage Ranking)

/* Value --> 1 <= PERCENT_RANK > 0 */

/* Formula = Current Row No - 1 / Total no of rows - 1 */
SELECT product_name, price,
       PERCENT_RANK() OVER (ORDER BY price DESC) AS p_rank,
       ROUND(
           PERCENT_RANK() OVER (ORDER BY price DESC) * 100,
           2
       ) AS rank_percentage
FROM product;
-- Query to identify how much percentage more expensive is "Galaxy Z Fold 3" 
-- when compared to all products
select product_name,per_rank from(
select *, percent_rank() over(order by price) as percentage_rank,
round(
 percent_rank()over(order by price)*100 )as per_rank
 from product )x where x.product_name ='Galaxy Z Fold 3';














