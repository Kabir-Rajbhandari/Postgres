CREATE DATABASE my_database;

\c my_database;


\l database;

SELECT VERSION();

SELECT datname FROM pg_database;

SELECT current_database();


\current postgres;



CREATE TABLE studentInfo(
    ROLL_NO SERIAL PRIMARY KEY,
    NAME VARCHAR (30) NOT NULL,
    AGE INT NOT NULL,
    EMAIL TEXT UNIQUE NOT NULL,
    ADDRESS VARCHAR (50) NOT NULL
);

SELECT * FROM studentInfo;

INSERT INTO studentinfo (name, age, email, address)
    VALUES('JOHN DOE', 16, 'doejohn123@gmail.com', 'California, USA');

INSERT INTO studentinfo (name, age, email, address)
    VALUES ('Ram Sharma', 20, 'sharma2026ram@gmail.com', 'Chitwan, Nepal'),
           ('Shree Pandey', 17, 'shree2083pandey@yahoo.com', 'Pokhara, Nepal');

drop table studentinfo;



select * from studentinfo where age >= 18;