### Basic:

Suppose their an web application (e-commerce, LMS), their is listing of the (product, categories, customers info,..) related data whereas the majorly involvement part is data (a information that need to be stored and use later on) so for store we need a persistent database, we cannot able to store in the local system RAM, as RAM is a volatile memory, cannot able to store reliable data on the RAM, so RAM is not a feasible storage to store a data. For persistent storage we do have hard disk, SSD, ROM in case of poweroff they store data permanently,until and unless overwrite, update the data.

Relational Database: data stored in a tabular form (rows and columns)

### Data

⇒ a information that need to store and use later on,

⇒ e.g. users, products, emails, pricing, orders, payment

⇒ data can exists in different forms: numbers, text, date, images, boolean etc.

⇒ In an application, manipulation is going on, [data is continuously created, read, updated and deleted (CRUD operations)]

⇒ As the application grows, managing large amounts of data becomes difficult

Database: for the sake of the persistent data management/ store (storage) i.e. database

### **Database**

⇒ A database is an organized system for storing and managing data,

⇒ It basically provides persistent storage for application data,

⇒ It allows to efficiently Create, Read, Update, Delete (CRUD) data,

⇒ Databases can handle large amounts of data and many concurrent users

⇒ A relational database organizes data into tables consisting of rows and columns

⇒ Tables can be connected through relationships (via Foreign Key [as the Foreign Key is said to be a Primary Key of another table]),

⇒ Examples of the relational database: PostgreSQL, MySQL, SQL Server, Oracle, SQLite,

⇒ The software that manages a database is called a DBMS (Database Management System).

![Basic concept of interconnection betwwen data, database, DBMS](./PostgreSQL_Practice/assets/diagram.jpg)

![Diagram](./PostgreSQL_Practice/assets/concept.jpg)

-> Postgres is not technically a database it is actually a Database Management System (DBMS) which reliably manage, retrive, manipulate the data, which is presents or store in a persistent storage (inside harddisk).

### About SQL (Structured Query Language):

=> It is a language used to communicate with relational databases,
=> It allows us to create, read, update, and delete data (CRUD),
=> SQL can also be used to define tables, relationships, constraints, indexes, etc
=> SQL is primarily a declarative language we tell the database whant we want, not exactly how to get it
=> Different database systems may have their own SQL extensions and syntax
-> Imperative Language (looping concept and conditions were include to get the data, how to get it concept - Javascript), declarative language (what we want concept - SQL)

```sql
    SELECT * FROM users WHERE age >18;

```

### Anatomy of SQL query:

=> SQL keywords: SELECT, FROM, \*, WHERE, operators, having, joins, group by,
