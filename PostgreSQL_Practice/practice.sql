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