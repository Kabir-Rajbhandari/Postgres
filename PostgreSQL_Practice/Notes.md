# Database
It's basically container that stores data, it can handle massive amount of data easily without any problems. More secure, easily access-able (usually organized way of storing data and can access able). The types of database are [Relational Database & Non-Relational Database]

- Basically provides persistent storage for application data.
- Allows to efficiently CRUD the data.
- Databases can handle large amounts of data and many concurrent users
- Each database is isloated - data in one database is not mixed with another

![Basic Diagram](./assets/concept.jpg)
![Concept](./assets/diagram.jpg)

### Data
A data is an information that we need to store and use it later on. It can be existed in different types [numbers, text, date, images, boolean etc.]

### Database Structure
Server ===> Databases ===> Schema ===> Objects (Table)

### Relational Database (SQL)
- stores data in a tabular format
- Like a spreadsheet (rows and columns)
- can have interconnection to the data 
- e.g. (Microsoft SQL Server, MySQL, PostgreSQL, Oracle)

### Non-Relational Database (NoSQL)
- e.g. Redis, MongoDB, Apache Cassandra etc.

## SQL (Structured Query Language) & NoSQL
It's a language use to talk/interrogate with the database.

- As the key:value, column-based, graph, document database are known as the NoSQL.


## DBMS (Database Management System)
It's a software that manages all the different request to database, and determines which request will execute first. (manage database)

### SQL Server
Where the database lives as the server must need to run 24/7, which also hold the database.

### PostgreSQL
PostgreSQL is a SQL database which basically organize data in a structure way.

### Schema
- Inside a database, you can organize objects using schemas.
- Think of schema as a folder - helps organize tables, views, function  etc.
- By default, every PostgreSQL database has a schema called **public**.

### Table
- A table is the main place where the data is stored. Each table has 
  - columns (define the data type of data)
  - rows (each record)

![Flow Concept](./assets/flow.jpg)

##### Phase 2
- CRUD operations

##### Phase 3
- Appropriate Data Type
- Constraints

#### Data Types
- SQL have multiple datatypes which include:
  - Numeric Data Types
  - Character/String Data Types
  - Boolean Type
  - Date and Time Type

- Numeric Data Types
  - SMALLINT [2 bytes integer (-32768 to 32767) {age}]
  - INTEGER / INT [4 bytes integer (-2B to 2B) {quantity}]
  - BIGINT [8 bytes integer {views}]
  - DECIMAL (P,S)/ NUMERIC (P,S) [Exact precision {price}]
  - REAL [4 byte floating point {rating}]
  - DOUBLE PRECISION [8-byte floating point]
  - SERIAL [Auto-increment integer]

- Character/String Data Types
  - CHAR(n) [Fixed-length string (pads with space) {code}] => code char(4), if values are put in it ('op') but it stores like this way 'op--'[- => space] 1-o,2-p,--3,--4 as we added the limit of 4, but in Varchar only uses the values not added any other space or anything
  - VARCHAR(n) [Variable-length string (limit n chars) {email}]
  - TEXT [unlimited-length string {bio,description}]

- Boolean Type
  - BOOLEAN [TRUE, FALSE, NULL {is_active}]  

- Date and Time Type
  - DATE [Only Date (2026-12-04) {DOB}]
  - TIME [Only Time (13:15:12) {login_time}]
  - TIMESTAMPTZ [With timezone {event_at}]
  - INTERVAL [Time difference {duration}]

#### Constraints
- PRIMARY KEY [Uniquely identifies each row {ID}]
- NOT NULL [Column must have a value {name}]
- UNIQUE [No duplicate values allowed {email}]
- DEFAULT [Provides default value if none {created_at TIMESTAMP DEFAULT now()}]
- CHECK [Validates values {age INT CHECK (age > 16)}]
- FOREIGN KEY [Links one table to anohter]


### Aggregation Functions
- COUNT() ==> Count number of rows
- SUM() ==> Add numeric values
- AVG() ==> Calculate average
- MIN() ==> Find smallest value
- MAX() ==> Find highest value

### ALTER
- ALTER statement used to add, update, delete data/columns in a table
- ALTER TABLE <tblName> ALTER column <colName> TYPE <dataType>
- ALTER TABLE <tblName> ADD <colName> ..
- ALTER TABLE DROP COLUMN <colName>
- UPDATE <tblName> SET <colName> = '' where <conditions>


### TRUNCATE
- basically clear all the data of a table
- TRUNCATE TABLE <tblName>

### String Functions
- String functions in PostgreSQL are used to manipulate text data such as names, categories, etc.
- It help for:
  - Clean text
  - Extract parts of a string
  - Convert cases
  - Replace or remove characters, so on.
- SUBSTR()/SUBSTRING(), LEFT(), RIGHT(), UPPER(), LOWER(), LENGTH(), CONCAT(), CONCAT_WS(), TRIM(), REPLACE()

### RELATIONS
- 1:1 relations
- 1:many relations [mostly used]
- many:many relations [not used commonly, and need junction table (3rd table)]

### JOINS
- INNER JOIN / JOIN (Default JOIN)
- LEFT JOIN
- RIGHT JOIN
- FULL JOIN
- CROSS JOIN

### VIEWS
- A view is a virtual table based on a SQL query. It does not store actual data, but shows results when accessed - just like a saved query.
- Why use views?
  - Simplify Complex Queries: Save a long query and access it like a table
  - Reuse Logic: No need to rewrite JOINS or filters again and again
  - Security: Expose only selected columns instead of giving full access to the table
  - Abstraction: Hide table complexity for front-end/dashboard users
  - Maintainability: If logic changes, update the view once changes reflect everywhere
- Syntax for creating views:
  - CREATE VIEW <view_name> AS 
    SELECT col1, col2
    FROM <tbl_name>
    WHERE conditions;

### Procedures
- A procedure is a block of SQL code that performs a series of operations - like inserting, deleting, updating or selecting data - and is sorted in the database.
- "Basically think of it like a function in programming"- once defined, can call it again and again without rewriting the logic.
- Benefits
  - Reusability: Write once, use many times
  - Security: Logic is stored in DB, no need to give direct access to all tables
  - Faster execution: Compiled and stored on the DB server
  - Encapsulation: Hide complex logic in one callable block
  - Multi-step operations: Perform multiple queries like insert + update + log creation in one
- Syntax for creating procedures
  - CREATE PROCEDURE procedure_name(param1 datatype, param2 datatype)
    LANGUAGE plpgsql 
    AS $$ 
    BEGIN
    -- SQL logic here
    END;
    $$;
    
    CALL procedure_name(value1, value2);
