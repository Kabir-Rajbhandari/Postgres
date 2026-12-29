-- Leetcode solution:
-- https://leetcode.com/studyplan/top-sql-50/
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

-- SELECT p.product_name, s.year, s.price
-- FROM Sales s
-- INNER JOIN Product p
-- ON s.product_id = p.product_id
-- ORDER BY s.year ASC;

-- SELECT v.customer_id, COUNT(v.visit_id) AS count_no_trans
-- FROM Visits v
-- LEFT JOIN Transactions t
-- ON v.visit_id = t.visit_id
-- WHERE t.visit_id IS NULL
-- GROUP BY v.customer_id
-- ORDER BY count_no_trans;

-- SELECT w1.id
-- FROM Weather w1
-- JOIN Weather w2
-- ON w1.recordDate - w2.recordDate = 1
-- WHERE w1.temperature > w2.temperature;

-- SELECT
--     f1.machine_id,
--     ROUND(AVG(f2.timestamp - f1.timestamp)::NUMERIC, 3) AS processing_time
-- FROM Activity f1
-- JOIN Activity f2
--     ON f1.machine_id = f2.machine_id
--     AND f1.process_id = f2.process_id
--     AND f1.activity_type = 'start'
--     AND f2.activity_type = 'end'
-- GROUP BY f1.machine_id;


-- SELECT e.name, b.bonus
-- FROM Employee e
-- LEFT JOIN Bonus b
-- ON e.empId = b.empID
-- WHERE b.bonus is NULL or b.bonus < 1000
-- ORDER BY b.bonus;


-- SELECT s.student_id, s.student_name, sub.subject_name, COUNT (e.student_id) as attended_exams
-- FROM Students s
-- CROSS JOIN Subjects sub
-- LEFT JOIN Examinations e
-- ON e.student_id = s.student_id
-- AND e.subject_name = sub.subject_name
-- GROUP BY s.student_id, s.student_name, sub.subject_name
-- ORDER BY s.student_id, s.student_name, sub.subject_name;


-- SELECT e1.name
-- FROM Employee e1
-- WHERE e1.id IN (
--     SELECT e2.managerId
--     FROM Employee e2
--     GROUP BY e2.managerId
--     HAVING COUNT (e2.id) >= 5
-- );