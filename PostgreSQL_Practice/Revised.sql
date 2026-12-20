-- Revised of all query:

CREATE DATABASE company;

select current_database();

-- date and time inbuilt function

SELECT current_time;
select current_date;
select localtime;
select now();

CREATE TABLE Employee(
  ID SERIAL PRIMARY KEY,
  firstName VARCHAR(50) NOT NULL,
  gender VARCHAR(10) NOT NULL,
  startDate DATE DEFAULT current_date,
    lastLogin TIMESTAMP DEFAULT  now(),
    salary INT check (salary > 0) NOT NULL,
    bonus NUMERIC(5,3) check ( bonus >= 0) NOT NULL UNIQUE DEFAULT 0.00,
    seniorManagement BOOLEAN NOT NULL DEFAULT FALSE,
    team VARCHAR (60) NOT NULL
);

-- update the table column via ALTER
/*
=> Alter table statement: To add a column to an existing table, use the ALTER TABLE statement.
=> Alter table statement is used to add, delete or modify columns in an existing table.
=> Alter table statement is also used to add and drop various constraints on an existing table.

*/
-- ALTER TABLE <tblName> ALTER COLUMN <colName> TYPE <Updated/Changed Type>;
ALTER TABLE employee ALTER column lastLogin type TIME;
ALTER TABLE employee ALTER COLUMN firstName TYPE VARCHAR (20);

-- add column via Alter
-- ALTER TABLE <tblName> ADD <columnName> datatype ..;
ALTER TABLE employee ADD e_code CHAR(4) NOT NULL DEFAULT 'E--0';


-- UPDATE STATEMENT
-- => The UPDATE statement is used to modify the value(s) in existing records in a table.
-- => if where clause is not their then all the values of the specific columns will be updated !!!
UPDATE employee SET bonus = 10.999 WHERE id = 4;

-- DROP statement
-- now removing the particular existing columns from a table, use DROP COLUMN statement
-- delete the column
-- ALTER TABLE <tblName> DROP COLUMN <colName>;
ALTER TABLE employee DROP COLUMN e_code;

-- RENAME A TABLE
-- ALTER TABLE employee RENAME TO employee_details;

SELECT * FROM employee;
-- RENAME STATEMENT
    ALTER TABLE employee RENAME column firstName TO userName;

-- SET DEFAULT
    ALTER TABLE employee ALTER COLUMN bonus SET DEFAULT 1.000;

-- REMOVE DEFAULT
    ALTER TABLE employee ALTER COLUMN bonus DROP DEFAULT;

-- ADD CONSTRAINT
-- ALTER TABLE employee ADD CONSTRAINT startDate check (startDate = now());

-- DROP CONSTRAINT
--    ALTER TABLE employee DROP CONSTRAINT employee_salary_check; -- remove the check constraint from the existing column
-- DELETE statement
-- delete specific row from a table
DELETE FROM employee WHERE id = 2;

-- delete all data from table
-- shows warning !!! (Clear all the existing data)
-- DELETE FROM employee;


-- truncate statement
-- TRUNCATE TABLE <tblName> RESTART IDENTITY: in the case that if the column uses SERIAL then if new rows are inserted then the ID value remains continue from the previous one so that uses RESTART IDENTITY to start from the very beginning. [1]
-- or another way to update is ALTER SEQUENCE <table_id_seq> RESTART WITH 1;

TRUNCATE TABLE employee RESTART IDENTITY;


SHOW TIMEZONE;
SELECT
    NOW(),
    CURRENT_TIMESTAMP,
    CURRENT_TIME,
    CURRENT_DATE;

-- set time zone to
SET TIME ZONE 'EST';

select now();


SELECT * FROM employee;

SELECT * FROM employee ORDER BY salary;

ALTER SEQUENCE employee_seq_id restart with 1;

-- inserting data

INSERT INTO employee (firstName, gender, startDate, salary, bonus, seniorManagement, team)
VALUES ('Douglas', 'Male', '1993-06-08',  97308, 6.945, TRUE, 'Marketing');


INSERT INTO employee(firstName, gender, startDate, lastLogin, salary, bonus, seniorManagement, team)
VALUES ('Thomas', 'Male', '1996-03-31',  '11:20:26',61933, 4.17, true, '');


INSERT INTO employee(firstName, gender, startDate, salary, bonus, seniorManagement, team)
VALUES ('Maria', 'Female', '1993-04-23',  130590, 11.858, false, 'Finance');

INSERT INTO employee (firstName, gender, startDate, lastLogin, salary, bonus, seniorManagement, team) VALUES ('Jerry', 'Male', '2005-04-03', now(), 138705, 9.34,true, 'Finance'),                                               ('Larry', 'Male', current_date, now(), 101004, 1.389, true, 'Client Services'),
                                                                                                             ('Ruby', 'Female', current_date, now(), 65476, 10.012, true, 'Product'),
                                                                                                             ('Angela', 'Female', '2005-11-22', '02:05:20', 95570, 18.523, true, 'Engineering');
ALTER TABLE employee RENAME TO emplopyeeDetails;

