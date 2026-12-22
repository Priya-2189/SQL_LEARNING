create database Window_functions;
use Window_functions;
CREATE DATABASE Window_functions;

USE Window_functions;

CREATE TABLE IF NOT EXISTS Window_functions.Offices (
  officeCode VARCHAR(10) NOT NULL,
  city VARCHAR(50) NOT NULL,
  phone VARCHAR(50) NOT NULL,
  addressLine1 VARCHAR(50) NOT NULL,
  addressLine2 VARCHAR(50) NULL DEFAULT NULL,
  state VARCHAR(50) NULL DEFAULT NULL,
  country VARCHAR(50) NOT NULL,
  postalCode VARCHAR(15) NOT NULL,
  territory VARCHAR(10) NOT NULL,
  officeLocation POINT NOT NULL SRID 4326,
  PRIMARY KEY (officeCode)
)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;
CREATE TABLE IF NOT EXISTS Employees (
  employeeNumber INT NOT NULL,
  lastName VARCHAR(50) NOT NULL,
  firstName VARCHAR(50) NOT NULL,
  extension VARCHAR(10) NOT NULL,
  email VARCHAR(100) NOT NULL,
  reportsTo INT NULL,
  jobTitle VARCHAR(50) NOT NULL,
  officeCode VARCHAR(10) NOT NULL,
  PRIMARY KEY (employeeNumber),
  INDEX fk_Employees_Employees_idx (reportsTo),
  INDEX fk_Employees_Offices_idx (officeCode),
  CONSTRAINT fk_Employees_Employees
    FOREIGN KEY (reportsTo)
    REFERENCES Employees (employeeNumber)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT fk_Employees_Offices
    FOREIGN KEY (officeCode)
    REFERENCES Offices (officeCode)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION
)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;
CREATE TABLE IF NOT EXISTS Customers (
  customerNumber INT NOT NULL,
  customerName VARCHAR(50) NOT NULL,
  contactLastName VARCHAR(50) NOT NULL,
  contactFirstName VARCHAR(50) NOT NULL,
  phone VARCHAR(50) NOT NULL,
  addressLine1 VARCHAR(50) NOT NULL,
  addressLine2 VARCHAR(50) NULL DEFAULT NULL,
  city VARCHAR(50) NOT NULL,
  state VARCHAR(50) NULL DEFAULT NULL,
  postalCode VARCHAR(15) NULL DEFAULT NULL,
  country VARCHAR(50) NOT NULL,
  salesRepEmployeeNumber INT NULL,
  creditLimit DOUBLE NULL DEFAULT NULL,
  customerLocation POINT NOT NULL SRID 4326,
  PRIMARY KEY (customerNumber),
  INDEX fk_Customers_Employees_idx (salesRepEmployeeNumber),
  CONSTRAINT fk_Customers_Employees
    FOREIGN KEY (salesRepEmployeeNumber)
    REFERENCES Employees (employeeNumber)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION
)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;
CREATE TABLE IF NOT EXISTS ProductLines (
  productLine VARCHAR(50) NOT NULL,
  textDescription VARCHAR(4000) NULL DEFAULT NULL,
  htmlDescription MEDIUMTEXT NULL DEFAULT NULL,
  image MEDIUMBLOB NULL DEFAULT NULL,
  PRIMARY KEY (productLine)
)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


CREATE TABLE IF NOT EXISTS Products (
  productCode VARCHAR(15) NOT NULL,
  productName VARCHAR(70) NOT NULL,
  productScale VARCHAR(10) NOT NULL,
  productVendor VARCHAR(50) NOT NULL,
  productDescription TEXT NOT NULL,
  quantityInStock SMALLINT NOT NULL,
  buyPrice DOUBLE NOT NULL,
  MSRP DOUBLE NOT NULL,
  productLine VARCHAR(50) NULL,
  PRIMARY KEY (productCode),
  INDEX fk_Products_ProductLines_idx (productLine),
  CONSTRAINT fk_Products_ProductLines
    FOREIGN KEY (productLine)
    REFERENCES ProductLines (productLine)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION
)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


-- 6. Orders
CREATE TABLE IF NOT EXISTS Orders (
  orderNumber INT NOT NULL,
  orderDate DATETIME NOT NULL,
  requiredDate DATETIME NOT NULL,
  shippedDate DATETIME NULL DEFAULT NULL,
  status VARCHAR(15) NOT NULL,
  comments TEXT NULL DEFAULT NULL,
  customerNumber INT NOT NULL,
  PRIMARY KEY (orderNumber),
  INDEX fk_Orders_Customers_idx (customerNumber),
  CONSTRAINT fk_Orders_Customers
    FOREIGN KEY (customerNumber)
    REFERENCES Customers (customerNumber)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION
)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


-- 7. OrderDetails
CREATE TABLE IF NOT EXISTS OrderDetails (
  orderNumber INT NOT NULL,
  productCode VARCHAR(15) NOT NULL,
  quantityOrdered INT NOT NULL,
  priceEach DOUBLE NOT NULL,
  orderLineNumber SMALLINT NOT NULL,
  PRIMARY KEY (productCode, orderNumber),
  INDEX fk_OrderDetails_Products_idx (productCode),
  INDEX fk_OrderDetails_Orders_idx (orderNumber),
  CONSTRAINT fk_OrderDetails_Products
    FOREIGN KEY (productCode)
    REFERENCES Products (productCode)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT fk_OrderDetails_Orders
    FOREIGN KEY (orderNumber)
    REFERENCES Orders (orderNumber)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION
)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


-- 8. Payments
CREATE TABLE IF NOT EXISTS Payments (
  checkNumber VARCHAR(50) NOT NULL,
  paymentDate DATETIME NOT NULL,
  amount DOUBLE NOT NULL,
  customerNumber INT NOT NULL,
  PRIMARY KEY (checkNumber),
  INDEX fk_Payments_Customers_idx (customerNumber),
  CONSTRAINT fk_Payments_Customers
    FOREIGN KEY (customerNumber)
    REFERENCES Customers (customerNumber)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION
)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


USE Window_functions;
SHOW TABLES;


USE Window_functions;

-- 1. Offices
INSERT INTO Offices
(officeCode, city, phone, addressLine1, addressLine2, state,
country, postalCode, territory, officeLocation)
VALUES
('1', 'New York', '2125551001', 'Main Street', NULL, 'NY', 'USA', '10001', 'NA', ST_GeomFromText('POINT(-74.0060 40.7128)', 4326, 'axis-order=long-lat')),
('2', 'London', '445551002', 'Baker Street', NULL, NULL, 'UK', 'NW16XE', 'EMEA', ST_GeomFromText('POINT(-0.1276 51.5074)', 4326, 'axis-order=long-lat')),
('3', 'Tokyo', '815551003', 'Sakura Street', NULL, NULL, 'Japan', '1000001', 'APAC', ST_GeomFromText('POINT(139.6917 35.6895)', 4326, 'axis-order=long-lat')),
('4', 'Mumbai', '915551004', 'MG Road', NULL, 'Maharashtra', 'India', '400001', 'APAC', ST_GeomFromText('POINT(72.8777 19.0760)', 4326, 'axis-order=long-lat')),
('5', 'Paris', '335551005', 'Paris Street', NULL, NULL, 'France', '75001', 'EMEA', ST_GeomFromText('POINT(2.3522 48.8566)', 4326, 'axis-order=long-lat'));


-- 2. Employees
INSERT INTO Employees
(employeeNumber, lastName, firstName, extension, email,
reportsTo, jobTitle, officeCode)
VALUES
(101, 'Smith', 'John', 'x101', 'john@example.com', NULL, 'President', '1'),
(102, 'Johnson', 'David', 'x102', 'david@example.com', 101, 'Sales Manager', '2'),
(103, 'Brown', 'Michael', 'x103', 'michael@example.com', 101, 'Sales Manager', '3'),
(104, 'Wilson', 'Robert', 'x104', 'robert@example.com', 102, 'Sales Rep', '4'),
(105, 'Taylor', 'James', 'x105', 'james@example.com', 102, 'Sales Rep', '5');


-- 3. Customers
INSERT INTO Customers
(customerNumber, customerName, contactLastName, contactFirstName,
phone, addressLine1, addressLine2, city, state, postalCode,
country, salesRepEmployeeNumber, creditLimit, customerLocation)
VALUES
(201, 'ABC Stores', 'Kumar', 'Raj', '9876543210', 'MG Road', NULL, 'Mumbai', 'Maharashtra', '400001', 'India', 104, 50000, ST_GeomFromText('POINT(72.8777 19.0760)', 4326, 'axis-order=long-lat')),
(202, 'Global Traders', 'Smith', 'Alex', '9876543211', 'Main Street', NULL, 'New York', 'NY', '10001', 'USA', 104, 60000, ST_GeomFromText('POINT(-74.0060 40.7128)', 4326, 'axis-order=long-lat')),
(203, 'Tech World', 'Brown', 'David', '9876543212', 'Park Road', NULL, 'London', NULL, 'NW16XE', 'UK', 105, 75000, ST_GeomFromText('POINT(-0.1276 51.5074)', 4326, 'axis-order=long-lat')),
(204, 'Smart Retail', 'Wilson', 'John', '9876543213', 'King Street', NULL, 'Tokyo', NULL, '1000001', 'Japan', 105, 45000, ST_GeomFromText('POINT(139.6917 35.6895)', 4326, 'axis-order=long-lat')),
(205, 'Prime Sales', 'Lee', 'Kevin', '9876543214', 'Central Road', NULL, 'Paris', NULL, '75001', 'France', 104, 90000, ST_GeomFromText('POINT(2.3522 48.8566)', 4326, 'axis-order=long-lat'));


-- 4. ProductLines
INSERT INTO ProductLines
(productLine, textDescription, htmlDescription, image)
VALUES
('Classic Cars', 'Vintage model cars', NULL, NULL),
('Motorcycles', 'Miniature motorcycles', NULL, NULL),
('Planes', 'Model airplanes', NULL, NULL),
('Ships', 'Model ships', NULL, NULL),
('Trains', 'Model trains', NULL, NULL);


-- 5. Products
INSERT INTO Products
(productCode, productName, productScale, productVendor,
productDescription, quantityInStock, buyPrice, MSRP, productLine)
VALUES
('P101', 'Ferrari 250 GTO', '1:18', 'AutoArt', 'Classic Ferrari model', 100, 50, 100, 'Classic Cars'),
('P102', 'Harley Davidson', '1:12', 'Maisto', 'Motorcycle model', 150, 30, 70, 'Motorcycles'),
('P103', 'Boeing 747', '1:100', 'Revell', 'Airplane model', 80, 90, 180, 'Planes'),
('P104', 'Titanic', '1:200', 'Revell', 'Ship model', 60, 120, 250, 'Ships'),
('P105', 'Steam Engine', '1:50', 'Hornby', 'Train model', 90, 75, 150, 'Trains');


-- 6. Orders
INSERT INTO Orders
(orderNumber, orderDate, requiredDate, shippedDate,
status, comments, customerNumber)
VALUES
(1001, '2025-01-10', '2025-01-20', '2025-01-15', 'Shipped', 'Delivered successfully', 201),
(1002, '2025-02-05', '2025-02-15', '2025-02-10', 'Shipped', 'On time', 202),
(1003, '2025-03-12', '2025-03-22', NULL, 'In Process', 'Processing order', 203),
(1004, '2025-04-08', '2025-04-18', '2025-04-12', 'Shipped', 'Fast delivery', 204),
(1005, '2025-05-15', '2025-05-25', NULL, 'Cancelled', 'Customer cancelled', 205);


-- 7. OrderDetails
INSERT INTO OrderDetails
(orderNumber, productCode, quantityOrdered, priceEach, orderLineNumber)
VALUES
(1001, 'P101', 5, 100, 1),
(1002, 'P102', 10, 70, 1),
(1003, 'P103', 3, 180, 1),
(1004, 'P104', 2, 250, 1),
(1005, 'P105', 4, 150, 1);


-- 8. Payments
INSERT INTO Payments
(checkNumber, paymentDate, amount, customerNumber)
VALUES
('CHK001', '2025-01-16', 500, 201),
('CHK002', '2025-02-11', 700, 202),
('CHK003', '2025-03-15', 540, 203),
('CHK004', '2025-04-13', 500, 204),
('CHK005', '2025-05-18', 600, 205);
show tables;
SELECT * FROM Offices;
SELECT * FROM Employees;
SELECT * FROM Customers;
SELECT * FROM ProductLines;
SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM OrderDetails;
SELECT * FROM Payments;

-- Over clause
-- Q: Show the list of all the payments made by 
-- the customers of Classic Models, and assign a unique payment number to each payment.
select *, row_number() over () as payment_number from payments;
/*Q: Express each payment made by a customer as a fraction
 of the total payment made by the customer.*/
 select *,Round(amount*100/(sum(amount) over (partition by customernumber )),2)as franction_number from payments;

/*Q: Show the running total of payments received by Classic Models, 
starting from the oldest to the newest. 
Show the checkNumber, customerNumber, paymentDate, amount, and runningTotal.*/


select checkNumber, customerNumber, paymentDate, amount,
sum(amount)over(partition by customernumber)as total,
sum(amount) over( partition by customernumber  order by paymentDate
 rows between unbounded preceding  and current row
 ) as sum
from payments;
select *from payments;
-- sum &avg
-- Show the running total and running average 
-- of payments by each customer, starting from the oldest to the newest.
select *, sum(amount) over (partition by customernumber 
order by paymentDate)
as runing_total,
 avg(amount) over (partition by customernumber 
 order by paymentdate) as runing_avg
 from payments;
 -- count
/*Q: Determine the team size for each employee,
 i.e., how many people report to the same manager as the employee.*/
 select employeenumber,lastname,firstname,reportsto ,
 count(*)  over (partition by reportsto)as teamsize from employees;
 select *from employees;
/*Q: For each order, show the order number, total order amount,
 and the difference 
between the order amount and the maximum/minimum order
 amount for the customer.*/
 select * from orders;
  select * from orderdetails;
  select *,round( max(order_value) over(partition by customernumber)-order_value ,2)as diffmaxOrder,
   round(min(order_value) over(partition by customernumber)-order_value ,2)as diffminOrder
  
  from(
  select o.ordernumber,o.customernumber,ROUND(sum(od.priceeach*od.quantityordered))
  as order_value  from orders o join  orderdetails od on
 o.ordernumber=od.ordernumber group by o.ordernumber )as OrderWithvalues;

-- ROW Number
-- Question: Provide serial numbers for the customers of 
-- each sales representative, sorted by dates of each customer’s earliest orders.
select *from orders;
select *,
 row_number() over(partition by salesRepEmployeenumber
 -- ORDER BY MONTH(EarlierDate)
 -- ORDER BY MONTH(EarlierDate)
 ) from(
select c.customernumber,c.customername,c.salesRepEmployeeNumber,
 min(o.orderdate)  as EarlierDate
from customers c join  orders o
 on c.customernumber=o.customernumber group by customernumber)as serialss;

-- RANK & DENSE_RANK
select *from Offices;
select *from employees;
select * ,row_number() over (order by emp_count)as rownumber,
rank()over (order by  emp_count) as ranknumber,dense_rank()
over (order by  emp_count)as denserank from (
select o.officecode,o.city ,count(*) as emp_count from offices
 o join employees e on o.officeCode=e.officecode group by o.officecode)as emp;

-- Question: Compute the quartile and percentile for each payment made by a 
-- customer. Output checkNumber, paymentDate, amount, customerNumber, 
-- quartile, and percentRank.
select *from payments;


select checknumber,paymentdate,amount, customernumber ,
ntile(4) over(partition by customernumber order by amount) as quartile,
percent_rank() over(partition by customernumber order by amount)as percentail
from payments;

-- Value Functions
-- LAG
--  Question: For each order, show the number of days elapsed since the
-- last order placed by the same customer.Output orderNumber, orderDate, customerNumber, and daysSinceLastOrder.
select ordernumber,orderdate,customernumber,
datediff(orderdate,lag(orderdate,1) over(partition by 
customernumber order by orderdate))as 
previousorder from orders;
select *from customers;
select *from orderdetails;

-- Question: List orders for each customer sorted by order amount
--  (highest to lowest) and display the difference
-- in amount between each order and the next highest order by the same customer.
select *,round(ordervalue-lead (ordervalue,1) over(partition by customernumber 
order by ordervalue desc) ,2)as highby 
from(
select o.ordernumber,o.orderdate,o.customernumber, sum(od.priceEach*
od.quantityOrdered)as ordervalue 
 from orders o join orderdetails od on o.ordernumber=od.ordernumber 
group by o.ordernumber) as x;

-- First ,Last and NthValue
-- First_value
/*Q: For each payment made by a customer, 
compute the difference between the payment amount
 and the first/second/last payment made by the customer.*/
select *,amount-first_value(amount) over (partition by customernumber order by paymentdate)
as difffirst from payments;

-- LastValue
select *,amount-last_value(amount) over (partition by customernumber 
order by paymentdate  rows between  current row and unbounded following) -- rows between unbounded preceding and unbounded following)
as difflast from payments;
-- Nth Value
select *,amount-nth_value(amount,2) over customerwindow
as diff2 from payments

Window customerwindow as
(partition by customernumber 
order by paymentdate rows between unbounded preceding and unbounded following);

-- Example 
/*Q: Find the percentage of the total spend a customer spent on each order on Amazon. Output the customer’s name, order details, 
and the percentage of their total spend for each order transaction rounded to the nearest whole number.
*/
SELECT c.name, o.order_details,
    ROUND(o.order_cost * 100 /
        CAST(SUM(o.order_cost) OVER
        (PARTITION BY c.name) AS FLOAT)
    ) AS percentage_of_total
FROM orders o JOIN customers c
    ON c.id = o.customer_id
ORDER BY c.name;

/*Q: You’re given a dataset of Uber rides with the traveling distance and
 cost for each ride. For each date, find the difference between the
 distance per dollar for that date and the average distance per dollar 
 for that month.*/
WITH daily_rides AS (
    SELECT ride_date,
        SUM(distance) / NULLIF(SUM(cost), 0) AS distance_per_dollar
    FROM uber_rides
    GROUP BY ride_date
)
SELECT *,
    AVG(distance_per_dollar) OVER (
        PARTITION BY YEAR(ride_date), MONTH(ride_date)
    ) AS monthly_avg,
    distance_per_dollar - AVG(distance_per_dollar) OVER (
        PARTITION BY YEAR(ride_date), MONTH(ride_date)
    ) AS difference
FROM daily_rides
ORDER BY ride_date;
/*Airbnb Interview Question

Q: Estimate the growth of Airbnb each year using the
 number of hosts registered as the growth metric.*/
/*Q: Find the top three unique salaries for each department in the company.
 Order the results alphabetically by department, and then by highest salary
 to lowest.*/
 WITH salary_cte AS (
    SELECT department, salary,
        ROW_NUMBER() OVER (
            PARTITION BY department
            ORDER BY salary DESC
        ) AS salaryRank
    FROM employees
    GROUP BY department, salary
)
SELECT *
FROM salary_cte
WHERE salaryRank <= 3
ORDER BY department, salary DESC;

/*Netflix Interview Question

Q: ABC Insurance Corp has developed a ML based predictive model to
 identify propensity of fraud claims. 
List the top 5 percentile claims identified by the model from each 
state in the US.*/

WITH fraud_cte AS (
    SELECT *,
        NTILE(20) OVER (
            PARTITION BY state
            ORDER BY fraud_score DESC
        ) AS fraud_rank
    FROM claims
)
SELECT *
FROM fraud_cte
WHERE fraud_rank = 1;





































