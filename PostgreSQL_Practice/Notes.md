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

