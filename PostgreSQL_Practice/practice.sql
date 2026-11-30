
-- create database:
CREATE DATABASE my_database;


-- use the specific database:


-- Drop an existing database 'employee'
DROP DATABASE postgres with (force);

-- checks where connection is established and the port number and version of the database server
SELECT current_database(), inet_server_port(), version();

