CREATE DATABASE school;

SELECT current_database();

-- Relationships & Joins
-- In a relational database, data is stored across multiple tables, and these tables are connected through relationships.
-- Types of relationships:
-- One to one (1:1)
-- One to many (1:M) -> most common
-- many to Many (M:M): => In a m:m relationship, don't directly connect the two tables using a foreign key. Instead, create a third table (called a junction table) that breaks the m:m into two 1:M relationships.


-- one to one relationships


-- primary key: unique identifier for each row in a table
-- foreign key: links one table to another by reference to the Primary Key of that table

CREATE TABLE students(
    student_id SERIAL PRIMARY KEY,
    name VARCHAR (60) NOT NULL
);

INSERT INTO students (name)
VALUES ('Akash Sharma'),
       ('Rohan Gupta'),
       ('Gopal Shrestha'),
       ('Amit Mehta');


SELECT * FROM students;

CREATE TABLE student_profiles (
    student_id INT PRIMARY KEY,
    address TEXT,
    age INT CHECK ( age >= 15) NOT NULL,
    phone CHAR(9) UNIQUE NOT NULL check(length(phone) = 9)
);

INSERT INTO student_profiles (student_id, address, age, phone)
VALUES (1, 'Kahtmandu, Nepal', 26, '987654321'),
       (2, 'Khulekhani, Kathmandu', 22, '123456789'),
       (3, 'Muktinath, Mustang', 24, '112233440'),
       (4, 'Patan, Lalitpur', 29, '009988771');

SELECT * FROM student_profiles;

-- 1:1 relationship establish
ALTER TABLE student_profiles
ADD CONSTRAINT fk_student_id FOREIGN KEY (student_id) REFERENCES students (student_id);


SELECT s.student_id, s.name, sp.address, sp.age, sp.phone
from students s
    JOIN student_profiles sp
        ON s.student_id = sp.student_id;



-- 1:M Relationships

CREATE TABLE student_info(
    student_id SERIAL PRIMARY KEY,
    student_name VARCHAR (50) NOT NULL,
    student_age INT NOT NULL CHECK ( student_age > 0),
    address TEXT NOT NULL
);

INSERT INTO student_info (student_name, student_age, address)
VALUES ('Akash Sharma', 15, 'Lalitpur'),
       ('Rohan Gupta', 18, 'Bhaktapur'),
       ('Gopal Shrestha', 14, 'Bandipur'),
       ('Amit Mehta', 16, 'Kanchanpur');

SELECT * FROM student_info;

CREATE TABLE subject_marks (
    mark_id SERIAL PRIMARY KEY,
    student_id INT,
    subject_name VARCHAR (50) NOT NULL,
    marks INT NOT NULL CHECK((marks >= 0) AND (marks <= 100)),
    FOREIGN KEY (student_id) REFERENCES  student_info (student_id)
);

SELECT * FROM subject_marks;


INSERT INTO subject_marks (student_id, subject_name, marks)
VALUES
    (1, 'English', 84),
    (1, 'Math', 88),
    (1, 'Science', 94),

    (2,'English', 80),
    (2, 'Math', 84),
    (2, 'Science', 74),

    (3,'English', 89),
    (3, 'Math', 83),
    (3, 'Science', 79),

    (4,'English', 97),
    (4, 'Math', 80),
    (4, 'Science', 71);

SELECT s.student_id, s.student_name, s.student_age, m.subject_name, m.marks
from student_info s
INNER JOIN subject_marks m
ON s.student_id = m.student_id;


SELECT s.student_name, m.subject_name, m.marks
from student_info s
JOIN subject_marks m
ON s.student_id = m.student_id
WHERE student_name = 'Amit Mehta';

 -- where s.student_name = 'Amit Mehta' // => returns only one row as the s.student_name contains single row of Amit Mehta only

-- JOINS
-- => JOINS are used to combine rows from two or more tables based on a related column, usually a primary key in one table and a foreign key in another.
-- => Why use JOINS?
-- - to merge related data spread across multiple tables.
-- - to write meaningful real-world queries.

-- Type of JOINS
-- 1. INNER JOIN: Returns only matching rows in both tables
-- 2. LEFT JOIN: Returns all rows from the left table, even if there's no match in the right table
-- 3. RIGHT JOIN: Returns all rows from the right table, even if there's no match in the left table
-- 4. FULL JOIN: Returns all rows from both tables, fills NULL for missing matches
-- 5. CROSS JOIN: Returns cartesian product (every combination)


 INSERT INTO student_info (student_name, student_age, address)
 VALUES('Hari Bahadur', 19, 'Banepa');


SELECT * FROM student_info;

-- LEFT JOIN

SELECT s.student_id, s.student_name, s.student_age, m.subject_name, m.marks
from student_info s
LEFT JOIN subject_marks m
ON s.student_id = m.student_id;


SELECT s.student_id, s.student_name, s.student_age, m.subject_name, m.marks
from student_info s
LEFT JOIN subject_marks m
ON s.student_id = m.student_id
WHERE student_name = 'Hari Bahadur';

-- RIGHT JOIN
SELECT s.student_name, m.subject_name, m.marks
from student_info s
RIGHT JOIN subject_marks m
ON s.student_id = m.student_id;

-- FULL JOIN

SELECT * FROM student_info s FULL JOIN subject_marks m
ON s.student_id = m.student_id;


-- CROSS JOIN

SELECT * FROM student_info s CROSS JOIN subject_marks m;

-- Many to many relationship
-- In a many-many relationship: one row in table A can be linked to many rows in table B, Similarly and one row in table B can be linked to many rows in table A.


select current_database();

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR (50)
);

INSERT INTO students
VALUES (1, 'Hari'),
       (2, 'Rohan'),
       (3, 'Bhuwon');


SELECT * FROM students;

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR (30)
);

INSERT INTO courses
VALUES (1001, 'DSA'),
       (1002, 'Backend with Python'),
       (1003, 'UI/UX');

SELECT * FROM courses;

-- now many to many relationship we need to create another junction table to establish a many to many relation between two tables

CREATE TABLE student_courses(
    student_id INT,
    course_id INT,
    -- -> known as composite primary key: 2 primary keys are used (combination of two primary keys  of a two table)
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES students (student_id),
    FOREIGN KEY (course_id) REFERENCES courses (course_id)
);

INSERT INTO student_courses
VALUES (1,1002),
       (1, 1003),
       (2, 1001),
       (2,1003),
       (3,1002);

SELECT * FROM student_courses;


-- -> Uses multiple joins as we have created the junction table
SELECT s.student_name, c.course_name
from student_courses sc
JOIN students s
ON sc.student_id = s.student_id
JOIN courses c
ON sc.course_id = c.course_id ;

-- -find all the courses taken by the student named 'Hari'

SELECT c.course_name, s.student_name
from student_courses sc
JOIN students s
ON sc.student_id = s.student_id
JOIN courses c
ON sc.course_id = c.course_id
WHERE s.student_name = 'Hari';