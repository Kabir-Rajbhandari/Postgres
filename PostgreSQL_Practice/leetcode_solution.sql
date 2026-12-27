
CREATE DATABASE leetcode_db;

select current_database();

-- leetcode exercise:

-- enum creation
CREATE TYPE low_fats AS ENUM ('Y', 'N');
CREATE TYPE recyclable AS ENUM ('Y', 'N');

CREATE TABLE products (
    products_id INT PRIMARY KEY,
    low_fats low_fats,
    recyclable recyclable
);

INSERT INTO products
VALUES (1, 'Y', 'Y'),
       (2,'Y', 'N'),
       (3,'Y', 'Y'),
       (4,'N', 'N'),
       (5,'N', 'N'),
       (6,'N', 'Y');

SELECT products_id
from products
where low_fats = 'Y' AND recyclable = 'Y';

SELECT * from products WHERE low_fats = 'N' AND recyclable = 'N';


-- SELECT name
-- FROM Customer
-- WHERE referee_id IS NULL OR referee_id != 2;


-- SELECT name, population, area
-- FROM World
-- WHERE area >= 3000000 OR population >= 25000000;

-- SELECT DISTINCT author_id AS id
-- FROM Views
-- WHERE viewer_id = author_id
-- ORDER BY author_id ASC;

-- SELECT tweet_id
-- FROM Tweets
-- WHERE length(content) > 15;

-- SELECT u.unique_id, e.name
-- FROM Employees e
-- LEFT JOIN EmployeeUNI u
-- ON u.id = e.id;

