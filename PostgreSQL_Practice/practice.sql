-- single-line comment
/*
    Multi-line Comments
*/

-- Creating Database:
CREATE DATABASE my_database;

-- changing/switching the database via \c (change) <db_name>, but this one basically works in psql shell this one is command not the query one, it can run and show the output
\c my_database;

-- similarly to this one, listing all the database from the Server
\l database;

-- usually shows the software downloaded version
SELECT VERSION();

-- this query list all the database
SELECT datname FROM pg_database;

-- shows the working database
SELECT current_database();

-- Creating Table
CREATE TABLE studentInfo(
    ROLL_NO SERIAL PRIMARY KEY,
    NAME VARCHAR (30) NOT NULL,
    AGE INT NOT NULL,
    EMAIL TEXT UNIQUE NOT NULL,
    ADDRESS VARCHAR (50) NOT NULL
);

-- Select query
SELECT * FROM studentInfo;

-- Insert Single Record Query
INSERT INTO studentinfo (name, age, email, address)
    VALUES('JOHN DOE', 16, 'doejohn123@gmail.com', 'California, USA');

-- Insert Multiple Record Query
INSERT INTO studentinfo (name, age, email, address)
    VALUES ('Ram Sharma', 20, 'sharma2026ram@gmail.com', 'Chitwan, Nepal'),
           ('Shree Pandey', 17, 'shree2083pandey@yahoo.com', 'Pokhara, Nepal'),
           ('Hari Bahadur', 23, 'bahadur12hari@outlook.com', 'Mustang, Nepal');

-- Delete query
Delete from studentInfo where studentinfo.name = 'Ram Sharma';
DELETE FROM studentInfo WHERE studentinfo.ROLL_NO = 3;

-- Delete all the data from the table;
DELETE FROM studentinfo;

-- TRUNCATE query
TRUNCATE TABLE studentinfo;
TRUNCATE TABLE studentInfo RESTART IDENTITY ;


-- Drop Query (Usually deleting the table from the database)
drop table studentinfo;

-- Select query, where clause
select * from studentinfo where age >= 18;


-- DDL (DATA DEFINITION LANGUAGE)
-- DML (DATA MANIPULATION LANGUAGE)
-- DQL (DATA QUERY LANGUAGE)


CREATE TABLE employee(
  employee_ID SERIAL PRIMARY KEY,
  employee_Name VARCHAR (50) NOT NULL,
  employee_Age INT NOT NULL,
  employee_Position VARCHAR (60) NOT NULL,
  employee_Salary BIGINT NOT NULL,
  employee_Email CHAR (100) UNIQUE NOT NULL
);

SELECT * FROM employee;
-- INSERT INTO employee [()if there is no square bracket after table name while inserting then we need to pass all the values in Values () but if we passed () and then variables / columns name we need to pass value as per passed columns name before VALUES.] VALUES
-- While inserting the values in a table use [''] single quotes only for the char,varchar,text not [""] double quotes
INSERT INTO employee (employee_Name, employee_Age, employee_Position, employee_Salary, employee_Email)
VALUES ('Peter', 27, 'Backend Developer', 200000, 'peter.backend@developer.com'),
       ('John', 24, 'QA Developer', 80000, 'john.qa@developer.com'),
       ('Ava', 28, 'UI/UX Designer',110000, 'ava.uiux@designer.com');


-- Select specific columns data only
-- SELECT employee_Age from employee;
-- SELECT employee_Email from employee;

SELECT employee_Name as Name from employee;

-- UPDATE table data
-- update value of the employee_Salary where the id is 2
UPDATE employee SET employee_Salary = 90000 WHERE employee_ID = 2;

SELECT * FROM employee;

-- DELETE query
DELETE FROM employee WHERE employee_ID = 3;


-- Data Types
/*
Numeric Data Types
Character/String Data Types
Boolean Data Type
Date and Time Data Types
*/

CREATE TABLE numeric(
    ID SERIAL,
    Age SMALLINT,
    Price NUMERIC(5,2),
    Rating REAL,
    Quantity INT
);

SELECT * FROM numeric;

-- in case of maximum bytes values numbers exceed it shows error out of range / out of field
INSERT INTO numeric (AGE, Price, Rating, Quantity)
VALUES (26, 111.01, 3.798465132, 6),
       (30, 222.02, 4.89764513298, 8);


-- Using Constraints:

CREATE TABLE mart(
    id SERIAL PRIMARY KEY,
    product_Name VARCHAR (100) NOT NULL,
    product_Price NUMERIC (5,2) NOT NULL CHECK (product_Price > 500.00),
    product_SerialNo CHAR(4) NOT NULL UNIQUE,
    product_Category VARCHAR (20) DEFAULT 'Mart Product' NOT NULL
);

SELECT * FROM mart;

INSERT INTO mart (product_Name, product_Price, product_SerialNo, product_Category)
VALUES ('Monitor', 999.00, '240Y', 'Electronics'),
       ('CPU', 999.00, 'ASUS','Hardware');

-- default value checking
INSERT INTO mart(product_Name, product_Price, product_SerialNo)
VALUES ('Keyboard', 899.78, 'Key1');


-- exercise:
CREATE TABLE products(
    -- Serial
    product_id SERIAL PRIMARY KEY,
    -- String
    name VARCHAR (50) NOT NULL,
    -- String
    -- CHECK (char_length(sku_code) = 8)
    sku_code CHAR (8) UNIQUE NOT NULL ,
    -- Number
    price NUMERIC(10,2) CHECK (price >= 0) NOT NULL,
    -- Check & Number
    stock_quantity INTEGER CHECK (stock_quantity >= 0),
    -- Boolean
    is_Available BOOLEAN DEFAULT TRUE,
    -- NOT NULL
    category TEXT NOT NULL,
    -- DATE current_date
    added_on DATE DEFAULT current_date,
    -- TIMESTAMP now()
    last_Update TIMESTAMP DEFAULT now()
);


SELECT * FROM products;

DROP TABLE products;

INSERT INTO products (name, sku_code, price, stock_quantity, is_Available, category)
VALUES ('Iphone', 'IPHONE01', 200000, 6, true, 'Mobile Phone'),
       ('Wireless Mouse', 'WM123456', 699.99, 17, true, 'Electronics'),
       ('Bluetooth Speaker', 'BS234567', 1599.00, 25, true, 'Electronics'),
       ('Laptop Stand', 'LS345678', 599.00, 11, false,'Accessories');


SELECT * FROM products where is_Available = false;


-- CHAR (8) it always store in 8 bit whether the value is below 8 bit or not so we need to check the CHAR data via check constraints, check (char_length(sku_code) = 8) it's check the sku_code value

-- Clauses and Operators and Aggregation functions

/*
    - Clauses are mainly used for querying the data and are kind of building blocks even all are using them from the start.
    i.e.
    SELECT - Choose which columns to display
    FROM - Specify the table
    WHERE - Filter rows based on condition
    GROUP BY - Group rows for aggregation
    HAVING - Filter aggregated groups (use after GROUP BY)
    ORDER BY - Sort the result in ascending or descending order
    LIMIT - Limit the number of rows returned
    AS - Rename columns or tables temporarily (aliasing)
    DISTINCT - Return only unique/distinct values
*/

-- question 1: Show the name and price of all products
-- SELECT clause
SELECT name, price from products;

-- question 2: Show all the products where the category is 'Electronics'
-- WHERE clause
SELECT * FROM products WHERE category = 'Electronics';

-- question 3: Group products by category. Show each category once.
-- GROUP BY clause
-- SELECT category FROM products WHERE price  >= 0 GROUP BY category;
SELECT category FROM products GROUP BY category;


-- question 4:

SELECT category, count(*) from products GROUP BY category HAVING count(*) > 1;

-- question 5: sort by price in ascending order
-- ORDER BY
-- defualt ascending order
-- and for descending order, use the keyword (Desc)
SELECT * FROM products ORDER BY price DESC;

-- AS clause
-- valid syntax
-- limit clause 2
SELECT name as Item_Name, price as Item_Price from products limit 2;

-- distinct clause
SELECT category from products;
SELECT DISTINCT category from products;


-- Clauses with operators
-- SELECT, FROM, WHERE, ORDER BY, GROUP BY, LIMIT, DISTINCT ..
-- These are primarily used to select and view data from the table, but sometimes, just selecting is not enough

-- We want to make our selections more powerful i.e.:
-- That's where operators and aggregation functions come into play.

-- Clauses with operators: Some of the basic operators are:
-- -Comparison (=, !=, <, >, <=, >=)
-- -Range (BETWEEN)
-- -Set (IN)
-- -Pattern (LIKE)
-- Logical (AND [Must need to be TRUE to execute], OR [Anyone can be TRUE to execute], NOT [true=false // false = true])
-- NULL and !NULL


SELECT * FROM products;
SELECT * FROM products WHERE category = 'Electronics';
SELECT * FROM products WHERE price > 1000;


-- particular range BETWEEN
-- same process via logical operator
-- select * from products where price > 200 and price < 1000;
SELECT * FROM products WHERE price BETWEEN 200 AND 1000;

-- checking the multiple data via IN
-- can also be done using or operator
-- select * from products where category = 'Electronics' or category = 'Accessories' or so on..
SELECT * FROM products WHERE category IN ('Electronics', 'Accessories');


-- pattern search
-- search from the very first letter need the Alphabet letter and then rest will handle via '%' ==> starts with
-- similarly to vice-versa if searching from the last %then the letter or anything i.e. ==> ends with
-- middle data one % anything % ===> match from the middle
-- use _ => underscore to specify the first letter could be anything after that it must be this and then %
select * from products where sku_code like 'BS%'; -- start with
select * from products where sku_code like '%1'; -- ends with
select * from products where sku_code like '%2%'; -- match from the middle one
-- this will check the first 2 letter could be anything but the 3rd one must be 1 and rest will be anything
select * from products where sku_code like '__1%';


select * from products where category != 'Electronics';

select * from products where NOT (category = 'Accessories');


SELECT * FROM products WHERE not (is_Available = True);

-- aggregation functions: Aggregation functions are used to summarize data. Instead of looking at every single row, use these functions to get overall insights (min/max value in a column)

-- shows number of rows(data) in a table..
SELECT COUNT (product_id) from products;
SELECT * FROM products;

-- sum()
SELECT SUM(price) AS toalSum_Price from products;


select sum(price) as sum_Electornics from products where category = 'Electronics';

-- min()
select min(price) as min_price from products;

-- max()
select max(price) as max_price from products;


-- solving !!!

-- display name and price of the cheapest product (subquery)
select name, price from products
where price = (select min(price) from products);


-- find average price of products
-- round function for decimal point
select  round(avg(price),2) as average_price from products
-- where category in ('Home & Kitchen', 'Fitness');
where category in ('Electronics');

select round(avg(price),2) as average_price from products
where category in ('Electronics', 'Accessories');

-- show product names and stock quantity where the product is available, stock is more than 5, and price is not equal to 500..

select name, stock_quantity from products where is_Available = true AND stock_quantity > 5 AND NOT (price = 500);


-- most expensive product in each category (name and price)

select name, price from products
where price =
      (select max(price) as most_expensive_products from products
        group by category);

select category, max(price) as max_price from products group by category;


select distinct upper(category) as upper_Category from products
    order by upper_Category desc;


-- String functions
-- First set of functions are upper, lower and length function.
-- UPPER(), LOWER(), LENGTH()

-- upper ()
SELECT upper(name) as UpperForm_Name from products where category = 'Accessories';

-- lower ()
SELECT lower(category) as LowerCase_Category from products where product_id = 3;

-- length ()
SELECT length(name) from products;
SELECT LENGTH(sku_code) from products;


-- substring: it is used to extract some portion from string, substring (text, location, length)
-- starts from 1
SELECT name, SUBSTR(sku_code,1,4) from products;
-- the 7 determines the starting point and the 3 determines the length (pick 3 character from 7[7,8,9]= WOR)
select lower(substring('HELLO WORLD', 7,3));

-- LEFT() & RIGHT() both have the use case similar to substring, --> Get <n> leftmost and rightmost elements

SELECT * FROM products;
SELECT LEFT(name, 3) from products;
SELECT RIGHT(sku_code, 3) from products;


SELECT * FROM products;
-- CONCAT(): joins two strings together
-- CONCAT_WS() contact with separator
SELECT concat(name, category) from products;

SELECT CONCAT(name,' ',category) as concatString from products;

SELECT CONCAT_WS('-', name, category, sku_code) as concat_ws_all from products;

-- TRIM() and REPLACE()
-- trim(): this function will remove all the spaces from the string.
-- replace(): this function will replace anything want

-- need to tell the colName other-wise shows error
SELECT replace(sku_code, left(sku_code,2), 'OG') from products;

SELECT name, left(sku_code,2) as alphaSKU from products;

select trim(sku_code) from products;

-- remove the blank spaces from the string
select trim('   PostgreSQL   ');

-- CASE
-- -> CASE is a conditional expression in SQL that works like an if-else or switch statement. It lets you return different values based on different conditions - all within the single query.


-- why use CASE ?
-- - to create custom columns on-the-fly (no changes done on main table columns)
-- - to categorize data based on certain logic
-- - to replace values conditionally
-- - to handle nulls or missing values gracefully
-- - to simplify complex logic inside SELECT queries

-- syntax of CASE in SQL
-- SELECT column1, CASE WHEN condition1 THEN result1 WHEN condition2 THEN result2 ... ELSE default_result END AS new_column_name FROM table_name;


SELECT name, price,
CASE WHEN (price >= 1000) THEN 'Expensive'
--     WHEN ((price >= 500) AND (price < 1000)) THEN 'neutral'
    WHEN price BETWEEN 500 AND 1000 THEN 'Neutral'
    ELSE 'Cheap'
    END AS custom_price_tag
FROM products;


select price from products where price = (SELECT min(price) as MinPriceElectronics from products where category = 'Electronics');

-- by adding this column the value is set to be null
ALTER TABLE products ADD COLUMN price_tag TEXT;

SELECT * FROM products;

-- this will update all the row (data) of the price_tag
UPDATE products SET price_tag = (
    CASE WHEN (price >= 1000) THEN 'Expensive'
    WHEN price between 500 AND 1000 THEN 'Neutral'
    ELSE 'Cheap'
    END
    );

-- availability of stock
select name,stock_quantity, is_Available,
       CASE WHEN is_Available THEN 'In-Stock'
           ELSE 'Out of stock'
END as stock_clearance
from products;


-- stock status
select name, stock_quantity, category, CASE
    WHEN stock_quantity > 100 THEN 'HIGH STOCK'
    WHEN stock_quantity BETWEEN 30 AND 100 THEN 'Medium Stock'
    ELSE 'Low Stock'
END AS stock_status
FROM products;


-- Relationships & Joins
-- In a relational database, data is stored across multiple tables, and these tables are connected through relationships.
-- Types of relationships:
-- One to one (1:1)
-- One to many (1:M) -> most common
-- many to Many (M:M): => In a m:m relationship, don't directly connect the two tables using a foreign key. Instead, create a third table (called a junction table) that breaks the m:m into two 1:M relationships.


-- one to one relationships
