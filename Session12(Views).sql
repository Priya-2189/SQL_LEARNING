show databases;
use sql_practice2;
SELECT * FROM tb_customer_data;

SELECT * FROM tb_product_info;

SELECT * FROM tb_order_details;
SELECT
    o.ord_id,
    o.date,
    p.prod_name,
    c.cust_name,
    (p.price * o.quantity) -
    ((p.price * o.quantity) *
    o.disc_percent / 100) AS cost
FROM tb_customer_data c
JOIN tb_order_details o
    ON o.cust_id = c.cust_id
JOIN tb_product_info p
    ON p.prod_id = o.prod_id
ORDER BY o.ord_id;
#creation of view
create view Order_summary as SELECT
    o.ord_id,
    o.date,
    p.prod_name,
    c.cust_name,
    (p.price * o.quantity) -
    ((p.price * o.quantity) *
    o.disc_percent / 100) AS cost
FROM tb_customer_data c
JOIN tb_order_details o
    ON o.cust_id = c.cust_id
JOIN tb_product_info p
    ON p.prod_id = o.prod_id
ORDER BY o.ord_id;

select *from order_summary;

-- whats is the main purpose if using a view/advantages of views.
#security:by hiding the query used to generate the view
#to simplify complex sql queries:sharing view is better than sharing complex queryw

/*we don't share the db cerdientials to any one so 
we create the role assing the permission and provide the cerdientials to the user*/

## create or replace
/*create or replace will create the view if not present ,if
present means it will replace the view
Rule:
cannot change the order of the column
cannot change the datatype of the field
cannnot change the names
*/

create or replace 
view Order_summary as SELECT
    o.ord_id as order_id,
    o.date as order_date,
    o.cust_id,
    p.prod_name,
    c.cust_name,
    (p.price * o.quantity) -
    ((p.price * o.quantity) *
    o.disc_percent / 100) AS cost
FROM tb_customer_data c
JOIN tb_order_details o
    ON o.cust_id = c.cust_id
JOIN tb_product_info p
    ON p.prod_id = o.prod_id
ORDER BY o.ord_id;

select *from order_summary;
