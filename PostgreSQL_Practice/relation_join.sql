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