
create database product;

select current_database();

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR (100) NOT NULL,
    category TEXT,
    price NUMERIC (10,2) check ( price >= 0.00),
    stock_quantity INT check (stock_quantity >= 0),
    is_available BOOLEAN DEFAULT FALSE,
    added_on DATE DEFAULT now()
);

SELECT * FROM products;

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    product_id INT,
    quantity INT check (quantity >= 0),
    order_date DATE DEFAULT now(),
    customer_name VARCHAR (50) not null,
    payment_method VARCHAR (50),
    CONSTRAINT fk_product
        FOREIGN KEY (product_id)
            REFERENCES products(product_id)
                    ON DELETE CASCADE

);

SELECT * FROM orders;
-- ON DELETE CASCADE means whenever the data is deleted from one date same linked row also deleted from relation made table, and vice_versa

ALTER TABLE products
ALTER COLUMN product_id TYPE INT;

SELECT * FROM products;

ALTER TABLE orders
ALTER COLUMN order_id TYPE INT;

INSERT INTO products
VALUES (1, 'Earpod', 'Electronics', 50000.02, 10,TRUE, '2026-01-01');

SELECT * FROM products;


-- to check all the columns datatype via query..
SELECT
    column_name,
    data_type
FROM information_schema.columns
WHERE table_name = 'products';


TRUNCATE TABLE products CASCADE;


SELECT * FROM products;

SELECT * FROM orders;


SELECT p.product_name, p.category, p.price, o.order_date, o.customer_name, o.payment_method
from products p
INNER JOIN orders o
ON p.product_id = o.product_id;

SELECT p.product_name, p.category, p.price, o.order_date, o.customer_name, o.payment_method
from products p
LEFT JOIN orders o
ON p.product_id = o.product_id;

SELECT p.product_name, p.category, p.price, o.order_date, o.customer_name, o.payment_method
from products p
RIGHT JOIN orders o
ON p.product_id = o.product_id;

SELECT p.product_name, p.category, p.price, o.order_date, o.customer_name, o.payment_method
from products p
FULL JOIN orders o
ON p.product_id = o.product_id;


-- Questions to solve:

-- 1: Show each order along with the product name and price.

SELECT o.order_id, o.order_date, o.quantity, o.customer_name, o.payment_method, p.product_name, p.price from orders o
INNER JOIN products p
ON o.product_id = p.product_id;


-- 2: Show all products even if they were never ordered
SELECT o.order_id, o.order_date, o.customer_name, p.product_name, p.price, p.stock_quantity
from orders o
RIGHT JOIN products p
ON o.product_id = p.product_id;

-- 3: shows orders for only 'ELECTRONICS' category.
SELECT p.product_id, o.order_date, o.customer_name, o.quantity, o.payment_method
FROM orders o
INNER JOIN products p
ON o.product_id = p.product_id
WHERE p.category = 'Electronics';


-- 4: List all orders sorted by product price (high to low)

SELECT o.order_date, o.customer_name, o.quantity, o.payment_method, p.price
from orders o
JOIN products p
ON o.product_id = p.product_id
ORDER BY price DESC;

-- 5: Show number of orders placed for each product.
SELECT p.product_name, COUNT(o.order_id) AS total_orders
from products p
LEFT JOIN orders o
ON p.product_id = o.product_id
GROUP BY p.product_name;

SELECT * FROM products;

-- 6: Show total revenue earned per product.
SELECT p.product_name, SUM(o.quantity * p.price) AS total_revenue
from products p
INNER JOIN orders o
ON p.product_id = o.product_id
GROUP BY p.product_name;

-- 7: show products where total order revenue > 2000

SELECT p.product_name, SUM (o.quantity * p.price) as revenue
from products p
INNER JOIN orders o
ON p.product_id = o.product_id
GROUP BY p.product_name
HAVING SUM (o.quantity * p.price) > 2000;

-- 8: Show unique customers who ordered 'Fitness' products.

SELECT DISTINCT o.customer_name, p.category
from orders o
INNER JOIN products p
ON o.product_id = p.product_id
WHERE p.category = 'Fitness';

SELECT * FROM products;
