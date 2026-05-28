# MySQL Complete Guide

> **📚 For PostgreSQL learning notes, visit: [postgresql-advanced-database-systems](https://github.com/aniket-bhadra/postgresql-advanced-database-systems)**

## Table of Contents

1. [Introduction: DB, DBMS, SQL & MySQL](#introduction-db-dbms-sql--mysql)
   - [MySQL Server & Workbench](#mysql-server--workbench)
   - [Root User](#root-user)
2. [Types of SQL Commands](#types-of-sql-commands-5-types)
3. [User Management](#user-management)
   - [Create User](#1-create-a-user)
   - [Grant Access to All Databases](#2-grant-access-to-all-databases)
   - [Grant Access to Specific Database](#3-grant-access-to-a-specific-database)
   - [Apply Changes & Verify User](#4-apply-changes)
   - [Remove Grants & Delete User](#remove-grants)
4. [Database Operations](#database-operations)
   - [Show, Create & Delete Database](#show-databases)
   - [Select Database](#select-database)
5. [Table Operations](#table-operations)
   - [Create Table](#create-table)
   - [Data Types](#data-types)
   - [Constraints](#constraints)
   - [Primary Key](#primary-key-pk)
   - [Foreign Key](#foreign-key-fk)
   - [Delete / Drop Table](#delete--drop-table)
   - [Show Tables](#show-tables)
6. [CRUD Operations](#crud-operations)
   - [Insert Row](#insert-row--record)
   - [Insert Multiple Rows](#insert-multiple-rows)
   - [Select](#select)
   - [Where Clause](#where-clause)
   - [NULL Check](#checks-for-null-values-in-the-where-clause)
   - [AS (Alias)](#as)
   - [Update Row](#update-row)
   - [Delete Row](#delete-row)
   - [All Types of DELETE](#all-types-of-delete)
7. [Altering Tables](#altering-tables)
   - [Add Column](#add-new-column)
   - [Drop Column](#drop-column)
   - [Modify Column](#modify-column)
   - [Rename Table](#rename-table)
   - [Concatenate Columns](#concatenate-columns)
8. [Operators](#operators)
   - [BETWEEN, IN, NOT, LIKE](#between--within-a-value-range)
9. [Querying Data](#querying-data)
   - [SELECT DISTINCT](#select-distinct-rows)
   - [LIKE & Pattern Matching](#like-searching)
   - [NOT LIKE](#not-like)
   - [LIMIT](#limit)
   - [ORDER BY](#order-by-sort)
10. [Aggregate Functions](#aggregate-functions)
11. [GROUP BY](#group-by)
    - [HAVING vs WHERE](#having-vs-where)
    - [General Query Order](#general-order-to-write-and-think-about-a-sql-query)
    - [ROLLUP & CUBE](#what-are-rollup-and-cube)
12. [Indexes](#create--remove-index)
13. [Joins](#joins-in-sql)
    - [INNER JOIN](#inner-join)
    - [Join Multiple Tables](#join-multiple-tables)
    - [LEFT JOIN](#left-join)
    - [RIGHT JOIN](#right-join)
    - [FULL JOIN](#full-join-mysql-workaround)
    - [Exclusive JOIN](#exclusive-join)
    - [SELF JOIN](#self-join)
    - [How to Think About Joins](#how-to-think-about-joins)
14. [UNION & UNION ALL](#union-vs-union-all)
15. [Subqueries](#sql-subqueries--inner-queries--nested-queries)
    - [Subquery in WHERE](#where-subquery)
    - [Subquery in FROM](#subquery-in-from-needs-alias)
    - [When to Use Subquery](#when-to-use-subquery)
    - [ANY, ALL, IN with Subqueries](#options-when-subquery-returns-multiple-rows)
16. [Views](#mysql-views)
    - [Prevent Update on View](#prevent-update-on-view)
17. [Transaction Control Language (TCL)](#transaction-control-language-tcl-commands-in-sql)
18. [SQL Query Execution Order](#sql-query-execution-order)
19. [SQL Working Behind the Scenes](#sql-working-behind-the-scenes)
    - [Express + MySQL](#express--mysql)
    - [Express + Prisma](#express--prisma)
    - [MySQL vs MongoDB Atlas](#mysql-vs-mongodb-atlas-cloud-hosting-comparison)
20. [Interview Questions](#imp-interview-qs)
21. [Window Functions & CTEs](#window-functions--ctes)
    - [GROUP BY vs Window Functions](#group-by-vs-window-functions)
    - [ROW_NUMBER, RANK, DENSE_RANK](#row_number-rank-dense_rank)
    - [LAG & LEAD](#lag--lead)
    - [CTE (WITH clause)](#cte-with-clause)

---

## Introduction: DB, DBMS, SQL & MySQL

1️⃣ **Database (DB)** → The database is where data is stored, cannot directly access this.

2️⃣ **DBMS (Database Management System)** → It's the software that manages the database.

3️⃣ **SQL (Structured Query Language)** → It's the language used to communicate with the DBMS.

4️⃣ **MySQL** → MySQL is specifically a DBMS, not "DB + DBMS." MySQL is software that manages databases, but it's not itself a database. You create databases within MySQL.

### Final Summary

- **DB** = Just storage for data ✓ it's just raw data storage
- **DBMS** = Software that manages the database ✓
- **SQL** = The language used to talk to the DBMS ✓
- **MySQL** = A DBMS that allows you to create and manage databases (not "DBMS + Database")

### Regarding SQL vs MySQL

A more accurate comparison would be:

- **SQL** is a standardized programming language used to manage and manipulate relational databases.
- **MySQL** is a specific database management system (DBMS) that uses SQL as its query language to interact with databases.

Think of it this way: SQL is like English — it's a language we use to ask questions. MySQL is like a specific person who knows English — it can listen to your English questions and perform tasks with your data like finding information, adding new information, changing information, or removing information from your selected database.

A database by itself is just a collection of data stored somewhere, like a big file cabinet full of papers. It doesn't do anything on its own.

The DBMS (Database Management System) is like a librarian who:

- Organizes all the papers in the file cabinet
- Helps you find specific information when you need it
- Makes sure only people with permission can access certain files
- Keeps everything neat and accessible
- Makes changes to the data when you ask

Without the DBMS (the librarian), the database (file cabinet) would just be a mess of information that would be very hard to use efficiently.

So when you use MySQL, you're actually using the DBMS part that organizes and manages the databases you create within it. It runs as a server on your system (called the "MySQL Server"). The server must be running to accept and process SQL commands.

---

### MySQL Server & Workbench

🔧 MySQL Workbench is a GUI tool to connect to and manage MySQL servers easily.  
🔌 A Connection is just a saved way to log in to a MySQL server (local or remote).  
⚠️ Connections ≠ Servers — they do not create servers, only connect to existing ones.  
🖥️ By default, only one MySQL server runs on your PC. If you want more, you must set them up manually; then, you can create connections to access them.

🧠 **MySQL Server is the engine that processes SQL commands, and we can talk to it via terminal or GUI tools like MySQL Workbench.** ✅

Each MySQL server = its own universe, its own root, and its own data.

- **MySQL Server** can be installed standalone or with **MySQL Workbench (GUI)**. During installation, it prompts you to **create a root user and set a password**.
- If the server is installed **as a Windows service**, it will **automatically start** whenever the system boots. If not, you must **manually start it** after installation.
- To interact with the MySQL server via **command-line**, you can either:
  - Add MySQL's `bin` folder to the **System Environment Variables**, then simply run `mysql -u root -p` in any terminal, or
  - Run it directly using the full path: `"C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root -p`
- This command opens the **MySQL CLI**, where you log in as root (or any user) and can manage/talk to the server. Example for another user: `mysql -u rohit -p`
- You can also use **MySQL Workbench GUI** to manage the server more easily. If you choose to install both the server and Workbench together, the server is **automatically installed, set as a service**, and starts on boot. If you install **only the GUI**, you'll need to install the server **manually** and configure it.

---

### Root User

The root user in MySQL Workbench is similar to the admin user you create when setting up a MongoDB Atlas cluster.

The root user in MySQL already has all permissions (superuser access). You don't need to define them. Inside MySQL Workbench, there is one default root user created when you set up MySQL.

We can create more users and choose whether a user has access to all databases or only specific databases in MySQL.

---

## Types of SQL Commands (5 Types)

**1. DDL (Data Definition Language)**
Defines DB schema.
**Examples**:

- `CREATE TABLE users (id INT);`
- `ALTER TABLE users ADD email VARCHAR(50);`

**2. DML (Data Manipulation Language)**
Manages table data (insert, update, delete).
**Examples**:

- `INSERT INTO users VALUES (1, 'Tom');`
- `UPDATE users SET name='Sam' WHERE id=1;`

**3. DQL (Data Query Language)**
Queries data.
**Examples**:

- `SELECT * FROM users;`
- `SELECT name FROM users WHERE id=1;`

**4. DCL (Data Control Language)**
Controls access/permissions.
**Examples**:

- `GRANT SELECT ON db.* TO 'user';`
- `REVOKE INSERT ON db.* FROM 'user';`

**5. TCL (Transaction Control Language)**
Manages transactions.
**Examples**:

- `COMMIT;`
- `ROLLBACK;`

---

## User Management

### 1. Create a User

```sql
CREATE USER 'dummy_user'@'localhost' IDENTIFIED BY 'password';
```

### 2. Grant Access to All Databases

```sql
GRANT ALL PRIVILEGES ON *.* TO 'dummy_user'@'%' WITH GRANT OPTION;
```

- `*.*` → All databases and all tables
- `'%'` → Allows access from any host
- `WITH GRANT OPTION` → Lets the user grant permissions to others
- Use the same host (like localhost, %, or specific IP) in both `CREATE USER` and `GRANT` statements. If they differ, MySQL treats them as different users and privileges won't apply.

### 3. Grant Access to a Specific Database

```sql
GRANT ALL PRIVILEGES ON dummy_db.* TO 'dummy_user'@'%';
```

- `dummy_db.*` → Only this specific database

### 4. Apply Changes

After granting permissions, run:

```sql
FLUSH PRIVILEGES;
```

This refreshes MySQL to recognize the new user and privileges.

### Verify User

```sql
SELECT user, host FROM mysql.user;
```

This lists all MySQL users along with the host they're allowed to connect from.

### Remove Grants

```sql
REVOKE ALL PRIVILEGES, GRANT OPTION FROM 'someuser'@'localhost';
```

### Delete User

```sql
DROP USER 'someuser'@'localhost';
```

MySQL Workbench connects locally, so any database you create is accessible only on your own machine (`localhost`).

**Why is an IP Address Needed?**

- If you only use Workbench locally, you don't need an IP — just use `'localhost'`.
- If you want to allow remote access (e.g., from another computer or a cloud server), MySQL needs to know which IPs are allowed to connect.
- This is useful in **production environments**, such as when using MySQL inside the **control panel of a hosting service like DigitalOcean**.

**What is `host`?**

- `'%'` → Allows access from **any IP address**
- `'localhost'` → Only allows access **from the same machine**
- `'192.168.1.100'` → Only allows access **from a specific IP**
- MySQL checks the IP of incoming connections. If it doesn't match, it denies access. ✅ MySQL server enforces this, not Workbench.

### .sql File

> A `.sql` file (like `user.sql`) contains **SQL queries** (e.g., `CREATE TABLE`, `INSERT`, `SELECT`, etc.)

**How it works:**

1. You write SQL commands inside `user.sql`
2. That file is executed by a tool (like **MySQL Workbench**, **CLI**, or a **script**)
3. The SQL inside it is sent to the **MySQL Server**
4. The server **interprets and executes** the queries

So yes, `user.sql` is just a **text file** — it doesn't do anything by itself. It's the **MySQL server** that processes the queries inside it.

A **database** holds multiple **tables** (e.g., employees, salaries), where **columns define structure** and **rows hold individual data**; SQL commands are **case-insensitive**, but **UPPERCASE is preferred** for highlighting syntax.

---

## Database Operations

### Show Databases

```sql
SHOW DATABASES;
```

### Create Database

```sql
CREATE DATABASE acme;

CREATE DATABASE IF NOT EXISTS college;
```

Creating a database or table shows "1 row affected" because MySQL adds a row to its **internal metadata**, not to your actual database. ✅

### Delete Database

```sql
DROP DATABASE acme;

DROP DATABASE IF EXISTS company;
```

### Select Database

```sql
USE acme;
```

---

## Table Operations

### Create Table

This is the schema design of the table → `column_name + data type + constraint`

- Defining column === designing schema
- Row === individual data

```sql
CREATE TABLE users(
   id INT AUTO_INCREMENT,
   first_name VARCHAR(100),
   last_name VARCHAR(100),
   email VARCHAR(50),
   password VARCHAR(20),
   location VARCHAR(100),
   dept VARCHAR(100),
   is_admin TINYINT(1),
   register_date DATETIME,
   PRIMARY KEY(id)
);
```

### Data Types

- **CHAR(n)**: Fixed-length string (reserves `n` bytes). E.g., `CHAR(50)` stores exactly 50 characters; unused space is padded.
- **VARCHAR(n)**: Variable-length string (up to `n` bytes). E.g., `VARCHAR(50)` uses only as much space as needed.
- **Limit**: Both support up to 255 chars. For larger text, use BLOB.
- **BLOB**: Stores binary/text data up to ~65,535 bytes. For ASCII/latin1, 1 character = 1 byte → 65,535 characters max. For UTF-8, 1 character = 1–4 bytes → Max characters less than 65,535 (depends on content). Used for files, large strings.
- **INT, TINYINT, BIGINT**: Store integer values of various ranges.
  - `TINYINT`: 1 byte → Range: -128 to 127 (signed), 0 to 255 (unsigned)
  - `BIGINT`: 8 bytes → Large range for high-precision numbers
- **BIT(n)**: Stores `n` bits.
  - `BIT(1)` → 0 or 1
  - `BIT(2)` → 00, 01, 10, 11 (4 combinations = 2 bits)
- **FLOAT, DOUBLE**: Store decimals.
  - `FLOAT`: 4 bytes (approx precision)
  - `DOUBLE`: 8 bytes (higher precision)
- **SIGNED/UNSIGNED**:
  - Use `UNSIGNED` if only positive values (e.g., age) to double positive range.
  - E.g., `TINYINT` signed: -128 to 127; `TINYINT UNSIGNED`: 0 to 255

### Constraints

Constraints are used to specify rules for data in a table:

```sql
-- NOT NULL
col1 INT NOT NULL

-- UNIQUE
col1 INT UNIQUE

-- PRIMARY KEY (not null + unique)
col1 INT PRIMARY KEY

-- FOREIGN KEY
id INT,
FOREIGN KEY(id) REFERENCES customer(id)
-- FOREIGN KEY(new_column_name) REFERENCES table_name(column_name)

-- DEFAULT (sets the default value of a column)
age INT DEFAULT 18

-- CHECK (limits the values allowed in a column)
CREATE TABLE city (
  city VARCHAR(50),
  age INT,
  CONSTRAINT age_check CHECK (age >= 18 AND city = "Delhi")
);

-- or simpler form
CREATE TABLE newTab (
  age INT CHECK (age >= 18)
);
```

### Primary Key (PK)

- Uniquely identifies each row in a table.
- Only **one PK** per table.
- Cannot be **NULL** and must be **unique**.
- Can be a **single column** or a **combination** (composite key). In composite PK, individual columns can have duplicates, but the **combination must be unique**.

```sql
id INT PRIMARY KEY
-- or
PRIMARY KEY(name, id)
```

### Foreign Key (FK)

- Column(s) in a table that refer to the **PK of another table**.
- Can have **duplicates** and **NULLs**.
- A table can have **multiple FKs**.

```sql
FOREIGN KEY (department_id) REFERENCES department(id)
ON UPDATE CASCADE
ON DELETE CASCADE
```

**CASCADE behavior:**

- `ON DELETE CASCADE`: Deletes dependent rows if referenced PK is deleted. If referenced PK (e.g. `user.id`) is deleted, all rows in FK table (e.g. `cart`) with matching FK (`user_id`) are **fully deleted**.
- `ON UPDATE CASCADE`: Updates FK values if referenced PK is updated. If referenced PK is updated, only the **FK column** (`user_id`) in dependent rows is **updated**, rest of the row stays unchanged.

⚠️ Always decide carefully if you need **CASCADE**, as it affects data integrity across tables.

### Delete / Drop Table

```sql
DROP TABLE tablename;
```

### Show Tables

```sql
SHOW TABLES;
```

---

## CRUD Operations

### Insert Row / Record

```sql
INSERT INTO users (first_name, last_name, email, password, location, dept, is_admin, register_date)
VALUES ('Brad', 'Traversy', 'brad@gmail.com', '123456', 'Massachusetts', 'development', 1, now());
```

### Insert Multiple Rows

```sql
INSERT INTO users (first_name, last_name, email, password, location, dept, is_admin, register_date)
VALUES
  ('Fred', 'Smith', 'fred@gmail.com', '123456', 'New York', 'design', 0, now()),
  ('Sara', 'Watson', 'sara@gmail.com', '123456', 'New York', 'design', 0, now()),
  ('Will', 'Jackson', 'will@yahoo.com', '123456', 'Rhode Island', 'development', 1, now()),
  ('Paula', 'Johnson', 'paula@yahoo.com', '123456', 'Massachusetts', 'sales', 0, now()),
  ('Tom', 'Spears', 'tom@yahoo.com', '123456', 'Massachusetts', 'sales', 0, now());
```

### Select

```sql
SELECT * FROM users;
SELECT first_name, last_name FROM users;
```

### Where Clause

```sql
SELECT * FROM users WHERE location = 'Massachusetts';
SELECT * FROM users WHERE location = 'Massachusetts' AND dept = 'sales';
SELECT * FROM users WHERE is_admin = 1;
SELECT * FROM users WHERE is_admin > 0;
```

### Checks for NULL Values in the WHERE Clause

```sql
SELECT * FROM customers WHERE email IS NULL;
```

### AS

Renames columns or expressions in query results.

```sql
SELECT first_name AS "First Name", last_name AS "Last Name" FROM employees;
```

### Update Row

```sql
UPDATE users SET email = 'freddy@gmail.com' WHERE id = 2;

UPDATE student SET marks = marks + 1;
-- this will update all rows

-- Before updating any existing data in MySQL, get out of safe mode:
-- SET SQL_SAFE_UPDATES = 0;  -- 0 = OFF
-- SET SQL_SAFE_UPDATES = 1;  -- 1 = ON
```

### Delete Row

```sql
DELETE FROM users WHERE id = 6;

DELETE FROM student WHERE marks < 33;
-- row-wise deletion performed with this
```

### All Types of DELETE

```sql
-- Deletes entire database
DROP DATABASE my_db;

-- DROP: Deletes entire table (structure + data). Table no longer exists.
DROP TABLE my_table;

-- TRUNCATE: Deletes all rows, but keeps table structure. You can insert new data right after.
TRUNCATE TABLE my_table;

-- Delete row-wise based on WHERE condition
DELETE FROM student WHERE marks < 33;

-- Delete column-wise
ALTER TABLE student DROP COLUMN age;
```

---

## Altering Tables

⭐ **ALTER** — used to change schema or the columns in a table.

### Add New Column

```sql
ALTER TABLE users ADD COLUMN age VARCHAR(3);
```

### Drop Column

```sql
ALTER TABLE student DROP COLUMN age;
```

Deletes column-wise.

### Modify Column

```sql
ALTER TABLE users MODIFY COLUMN age INT(3);

-- or rename + change datatype
ALTER TABLE tableName
CHANGE COLUMN oldName newName newDatatype newConstraint;

-- just rename with same data type
ALTER TABLE table_name CHANGE old_column_name new_column_name SAME_DATATYPE;
```

**Use `MODIFY COLUMN`** when:

- You want to **change datatype or constraints** only.
- Column **name stays the same**.
- E.g., widen `VARCHAR(5)` → `VARCHAR(50)`

**Use `CHANGE COLUMN`** when:

- You want to **rename the column**
- And/or **change datatype/constraints**

### Rename Table

```sql
ALTER TABLE tableName RENAME TO newTableName;
```

### Concatenate Columns

```sql
SELECT CONCAT(first_name, ' ', last_name) AS 'Name', dept FROM users;
```

---

## Operators

**Arithmetic:** `+`, `-`, `*`, `/`, `%`

**Comparison:** `=` (equal to), `!=`, `>`, `>=`, `<=`, `<`

**Logical:** `AND`, `OR`, `NOT`, `IN`, `BETWEEN`, `ALL`, `LIKE`, `ANY`

**Bitwise:** `&` → Bitwise AND, `|` → Bitwise OR

- `IN` → Matches any listed value
- `BETWEEN` → Within a value range
- `LIKE` → Pattern-based string match

### BETWEEN — Within a value range

```sql
SELECT * FROM products WHERE price BETWEEN 100 AND 500;
```

### IN — Matches any listed value

```sql
SELECT * FROM employees WHERE department IN ('HR', 'IT', 'Finance');
```

### NOT — Negates condition

```sql
SELECT * FROM students WHERE NOT city = 'Delhi';
```

### LIKE — Pattern match

```sql
SELECT * FROM customers WHERE name LIKE 'A%';
```

---

## Querying Data

### Select Distinct Rows

Removes duplicate rows from query results.

```sql
SELECT DISTINCT location FROM users;
```

### LIKE (Searching)

```sql
-- Finds any values that start with "d"
SELECT * FROM students WHERE name LIKE 'd%';

-- Finds any values that start with "dev"
SELECT * FROM students WHERE name LIKE 'dev%';

-- Finds any values that end with "t"
SELECT * FROM students WHERE name LIKE '%t';

-- Finds any values that have "e" in any position
SELECT * FROM students WHERE name LIKE '%e%';

-- Finds any values that start with "a" and are at least 2 characters in length
SELECT * FROM students WHERE name LIKE 'a_%';

-- Finds any values that start with "a" and are at least 3 characters in length
SELECT * FROM students WHERE name LIKE 'a__%';

-- Finds any values that start with "a" and ends with "o"
SELECT * FROM students WHERE name LIKE 'a%o';
```

### NOT LIKE

```sql
SELECT * FROM users WHERE dept NOT LIKE 'd%';
```

### LIMIT

```sql
-- Give first 3 rows
SELECT * FROM student LIMIT 3;

SELECT * FROM student WHERE marks > 80 LIMIT 3;
```

### Order By (Sort)

```sql
SELECT * FROM users ORDER BY last_name ASC;
SELECT * FROM users ORDER BY last_name DESC;

-- Sorting by Expressions
SELECT name, price, price * 1.1 AS discounted_price FROM products ORDER BY discounted_price;
-- We get 3 columns: name, price, and discounted_price (calculated, doesn't exist in DB)

-- Sorting NULL Values
-- By default, NULL values are considered the smallest in ascending order and the largest in descending order.
SELECT column_name FROM table_name ORDER BY column_name NULLS LAST;

-- Sort by multiple columns
SELECT rollno, marks, city, name FROM student ORDER BY rollno, city;
-- Sorts first by rollno, and if same, by city

-- SELECT decides column display order.
-- ORDER BY decides row sort order.
```

---

## Aggregate Functions

Aggregate functions perform calculations on a set of values and return a single value. To operate on a column's values, we use the function before the column name.

- `COUNT()`
- `MAX()`
- `MIN()`
- `SUM()`
- `AVG()`

```sql
SELECT MAX(marks) FROM student;
SELECT AVG(marks) FROM student;
SELECT COUNT(id) FROM users;
SELECT MAX(age) FROM users;
SELECT MIN(age) FROM users;
SELECT SUM(age) FROM users;
SELECT UCASE(first_name), LCASE(last_name) FROM users;
```

Aggregate functions return a single value. If you want to see other columns along with the result of an aggregate function, you need to use the `GROUP BY` clause.

```sql
-- ❌ NOT allowed
SELECT MAX(marks), name FROM student;

-- ✅ Allowed
SELECT AVG(marks), COUNT(rollno) FROM student;

-- Filter rows then apply aggregate
SELECT SUM(salary) FROM employees WHERE dept = 'Marketing';
```

**Aggregate Functions — Different Types of Use Cases:**

```sql
-- Apply aggregate function on all rows of a column
SELECT AVG(salary) FROM employees;

-- Apply aggregate function on selected rows of a column
SELECT AVG(salary) FROM employees WHERE dept = 'Marketing';

-- Group by a column, then apply aggregate on each group separately
SELECT dept, AVG(salary) FROM employees GROUP BY dept;
```

---

## GROUP BY

⭐ **GROUP BY** — groups rows that have the same values. Unique values are created as separated groups.

```sql
SELECT age, COUNT(age) FROM users GROUP BY age;
SELECT age, COUNT(age) FROM users WHERE age > 20 GROUP BY age;
```

We generally use `GROUP BY` with aggregation functions. When we apply an aggregation function with `GROUP BY`, the function operates on each group separately.

```sql
-- Creates groups based on city column
SELECT city FROM student GROUP BY city;

-- Calculates average marks per city group
SELECT city, AVG(marks) FROM student GROUP BY city;
-- Output: Pune - 78, Mumbai - 89, Delhi - 65

-- Counts number of students per city
SELECT city, COUNT(rollno) FROM student GROUP BY city;
-- Output: Pune - 1, Mumbai - 2, Delhi - 3

-- Groups by grade and counts each grade
SELECT grade, COUNT(grade) FROM student GROUP BY grade;
-- Output: C - 2, A - 1, B - 3
```

If we group only by city, then all rows with the same city will be in one group. If we group by city and year, then only rows with the same city AND same year will be in one group.

```sql
-- Find total salary given in each dept
SELECT dept, SUM(salary) FROM employees GROUP BY dept;
```

### HAVING vs WHERE

- **WHERE** helps when you need to apply a condition on individual rows.
- **HAVING** helps when you need to apply a condition on groups (after using `GROUP BY`).

```sql
-- Get total number of students in each city
SELECT city, COUNT(rollno)
FROM student
GROUP BY city;

-- Filter cities where maximum marks are greater than 90
SELECT city, COUNT(rollno)
FROM student
GROUP BY city
HAVING MAX(marks) > 90;
```

### General Order to Write and Think About a SQL Query

```sql
SELECT columns
FROM table_name
WHERE row_condition
GROUP BY columns
HAVING group_condition
ORDER BY column ASC/DESC
LIMIT number;
```

| Clause     | What It Does                                        |
| ---------- | --------------------------------------------------- |
| `SELECT`   | What columns/data you want to show in the result    |
| `FROM`     | From which table to fetch the data                  |
| `WHERE`    | Filters **rows** before grouping (acts on each row) |
| `GROUP BY` | Groups rows based on one/more columns               |
| `HAVING`   | Filters **groups** (acts after grouping)            |
| `ORDER BY` | Sorts the final result                              |
| `LIMIT`    | Controls how many rows to return (top N)            |

**Example Query:**

```sql
SELECT city
FROM student
WHERE marks > 80
GROUP BY city
HAVING MAX(marks) >= 93
ORDER BY city ASC
LIMIT 1;
```

**Step-by-Step Breakdown:**

1. **FROM student** → Look at the student table.
2. **WHERE marks > 80** → Keep only students with marks > 80.
3. **GROUP BY city** → Group those students by city.
4. **HAVING MAX(marks) >= 93** → Keep only city groups where the highest mark is at least 93.
5. **ORDER BY city ASC** → Sort the result alphabetically by city.
6. **LIMIT 1** → Show only the first row from the sorted result.

**Quick Tips — Always ask yourself:**

- What do I need to show?
- What rows to keep?
- Do I need to group?
- Do I need to filter groups?
- In what order?
- How many?

**Important Notes on WHERE vs HAVING:**

- `WHERE` is applied to **every row** _before_ any grouping happens. You can filter rows based on **any column**, even if that column isn't in the `SELECT` clause.
- `HAVING` is applied **after grouping**, so it filters **entire groups**, not rows. You can only use columns used in `GROUP BY`, or aggregated values like `SUM()`, `COUNT()`, etc.
- When you use a `JOIN`, it creates a **new combined table**. You can `SELECT` any column from that joined result and apply `WHERE` using any column from that combined table. But when using `HAVING` after a join with `GROUP BY`, you're still restricted to aggregated values or `GROUP BY` columns.

**Execution order:** `FROM` → `WHERE` → `GROUP BY` → aggregates → `HAVING` → `SELECT` → `ORDER BY`

### What are ROLLUP and CUBE?

These are **advanced GROUP BY extensions** used to generate **summary reports** with subtotals and grand totals.

**ROLLUP** — Adds subtotals + grand total in hierarchy order. Useful for single-direction aggregation (e.g., region → country → city).

```sql
GROUP BY region, country WITH ROLLUP
```

**CUBE** — Adds all possible subtotal combinations (multi-dimensional totals). More detailed than `ROLLUP`.

```sql
GROUP BY CUBE(region, country)
```

---

## Create & Remove Index

- In MySQL, **primary key columns are automatically indexed**.
- If a **non-primary column** (e.g. `location`) is **frequently queried**, we create an **index** on it to **speed up SELECTs**.
- **Downside**: Write operations (INSERT, UPDATE, DELETE) become **slower** because MySQL must **maintain the indexes**.

**Impact on Write Operations:**

- **INSERT**: Becomes slower since MySQL must **add new data to all relevant indexes**.
- **UPDATE (indexed column)**: Slower because MySQL must **modify the index** to reflect the new value.
- **UPDATE (non-indexed column)**: **No impact on index**, so it's **faster**.
- **DELETE**: MySQL must **remove the row from all related indexes**, causing overhead.

```sql
CREATE INDEX LIndex ON users(location);
DROP INDEX LIndex ON users;
```

---

## Joins in SQL

Suppose we have multiple tables and we want to join rows of 3 tables based on a common column — to achieve this, we use SQL JOIN. Having a foreign key is not compulsory.

### INNER JOIN

Returns records that have matching values in both tables.

```sql
SELECT * FROM student INNER JOIN course ON student.id = course.id;
-- student.id = course.id means we're finding rows where the id in the student table
-- has the same value as the id in the course table.

-- With alias
SELECT * FROM student AS s
INNER JOIN course AS c
ON s.id = c.id;
```

### Join Multiple Tables

```sql
SELECT
  comments.body,
  posts.title,
  users.first_name,
  users.last_name
FROM comments
INNER JOIN posts ON posts.id = comments.post_id
INNER JOIN users ON users.id = comments.user_id
ORDER BY posts.title;
```

### LEFT JOIN

All from left + matches from right.

```sql
SELECT *
FROM student AS s
LEFT JOIN course AS c ON s.id = c.id;
```

### RIGHT JOIN

All from right + matches from left.

```sql
SELECT *
FROM student AS s
RIGHT JOIN course AS c ON s.id = c.id;
```

### FULL JOIN (MySQL workaround)

All from both tables.

```sql
SELECT *
FROM student AS s
LEFT JOIN course AS c ON s.id = c.id
UNION
SELECT *
FROM student AS s
RIGHT JOIN course AS c ON s.id = c.id;
```

### Exclusive JOIN

Only rows with no match:

**Only in right:**

```sql
SELECT *
FROM student AS s
RIGHT JOIN course AS c ON s.id = c.id
WHERE s.id IS NULL;
```

**Only in left:**

```sql
SELECT *
FROM student AS s
LEFT JOIN course AS c ON s.id = c.id
WHERE c.id IS NULL;
```

### SELF JOIN

Join a table with itself to show internal relationships.

```sql
SELECT b.name AS employee, a.name AS manager
FROM employee AS a
JOIN employee AS b ON a.id = b.manager_id;
```

✔️ Useful when a table holds **multiple roles/types of related data**, and you want to connect them within the same table.

### How to Think About Joins

When we want to connect two or more tables in SQL, we use **JOINs**. JOIN takes those tables and gives us a **new combined table**. From this new table, we can **select columns**, and also **use WHERE** to filter rows like normal.

**How JOIN actually works:**

Let's say we have `tableA` and `tableB`. We pick **a column from each table** (usually with related values), and SQL tries to **match the values** in those columns. For every row in `tableA`, SQL **checks if that value exists** in `tableB`'s column. If a match is found, it **joins the two rows side by side** (horizontally).

**Types of JOINs:**

1. **INNER JOIN** — Only shows **rows that match** in both tables.
2. **LEFT JOIN** (LEFT OUTER JOIN) — Shows **all rows from the left table**. If a row matches with right, they're joined. If it **doesn't match**, the row still appears — but with **NULLs** from right. Final table = everything from left + matched stuff from right.
3. **RIGHT JOIN** (RIGHT OUTER JOIN) — Same as LEFT JOIN but focused on the **right table**. Shows **all rows from right**, and if matched with left, they're joined. If no match, still shows, with **NULLs** for left side.
4. **FULL JOIN** (FULL OUTER JOIN) — Combines **everything** from both tables. If rows match, they're joined. If rows **don't** match, they still show, with **NULLs** for the missing side.
5. **LEFT/RIGHT EXCLUSIVE JOIN** (Anti Join) — Shows **only unmatched rows**. LEFT EXCLUSIVE: rows in left table that didn't match anything in right. RIGHT EXCLUSIVE: rows in right table that didn't match anything in left.
6. **SELF JOIN** — When you **join a table to itself**. Useful when one table has **related data in different rows** (like employee and manager). We give it two aliases and join one column to another in the same table.

---

## UNION vs UNION ALL

- **UNION** is used to **combine results** from multiple `SELECT` statements and **removes duplicates**.
- **UNION ALL** does the **same**, but **keeps duplicates**.

```sql
SELECT columns FROM tableA
UNION
SELECT columns FROM tableB;
```

**Using UNION on the same table:**

```sql
SELECT name FROM employee
UNION
SELECT name FROM employee;
-- Returns all unique names
```

> **UNION = combine + remove duplicates**
> **UNION ALL = combine + keep duplicates**

JOIN — joins two or more tables based on a column, horizontally side by side, and gives a new combined table.
UNION — joins two or more SELECT statement results vertically, one result after another, and then removes the duplicate rows. So when we simulate full join with UNION, UNION takes the result of left join and right join, vertically joins both results one after another, and then removes the duplicates.

---

## SQL Subqueries / Inner Queries / Nested Queries

Used in: `SELECT`, `FROM`, `WHERE`. Typically 2 `SELECT` statements. Commonly with `WHERE`.

### WHERE Subquery

```sql
SELECT full_name, marks
FROM student
WHERE marks > (
  SELECT AVG(marks) FROM student
);
```

### Subquery in FROM (needs alias)

```sql
SELECT MAX(marks)
FROM (
  SELECT * FROM student WHERE city = 'Delhi'
) AS temp;
```

### When to Use Subquery

**1. When you need extra columns with aggregate results:**

Aggregate functions (`MAX`, `AVG`) return a single value — so you can't get other columns like name along with them. When using `GROUP BY`, aggregate works per group. So if you want to get extra columns with aggregate results, use a subquery.

```sql
SELECT full_name FROM student WHERE marks = (
  SELECT MAX(marks) FROM student WHERE city = "delhi"
);
```

**2. When you want to filter rows based on overall logic, like "greater than average":**

```sql
-- Retrieve product names and quantities for orders with total cost greater than average price
SELECT ProductName, Quantity
FROM Products
WHERE Price * Quantity > (SELECT AVG(Price) FROM Products);

-- Another example
SELECT name, marks
FROM student
WHERE marks > (SELECT AVG(marks) FROM student);
```

**Basic Rule:** When using `=`, `>`, `<`, etc. with subqueries → subquery **must return exactly 1 row**. Otherwise → **"subquery returns more than 1 row"** error.

### Options When Subquery Returns Multiple Rows

**1. Use `IN` or `NOT IN` — Compare against any value in list:**

```sql
WHERE value IN (SELECT col FROM ...)
```

**2. Use `ANY` / `SOME` — Compare with at least one value:**

```sql
WHERE value > ANY (SELECT col FROM ...)
```

**3. Use `ALL` — Compare with every value:**

```sql
WHERE value > ALL (SELECT col FROM ...)
```

**4. Use aggregate (`MIN`, `MAX`) to convert multiple rows to single value:**

```sql
WHERE value > (SELECT MIN(col) FROM ...)
```

**5. Use `LIMIT 1` carefully (not always logically correct):**

```sql
WHERE value = (SELECT col FROM ... LIMIT 1)
```

**Quick Meaning Recap:**

- `= ANY` ➝ same as `IN`
- `> ANY` ➝ greater than **at least one**
- `> ALL` ➝ greater than **every**
- `=`, `>`, `<` ➝ needs **exactly 1 row** from subquery (unless using ANY/ALL)

---

## MySQL Views

- A **view** is a **virtual table** based on the result of an SQL query.
- A **table** is **real** and stores actual data.
- A **view** does **not store data** itself — it shows data from one or more real tables and behaves like a temporary or virtual table.
- A view always shows **up-to-date data**.
- The database **rebuilds the view** every time it is queried.

```sql
-- Create a view
CREATE VIEW view1 AS
SELECT rollno, name FROM student;

-- Query the view like a table
SELECT * FROM view1;

-- Delete a view
DROP VIEW view1;
```

**Update via a view:** If the view allows it, using `UPDATE` on the view **also updates** the real table.

### Prevent Update on View

No direct keyword to make a view read-only. But we have **two indirect ways**:

**1. Structure-based restriction (logical way):**

- **Exclude primary keys** or use complex queries (joins, aggregates, etc.).
- No primary key = no clear target to update = MySQL blocks the update.

**2. Permission-based restriction (access control way):**

```sql
REVOKE UPDATE ON view_name FROM 'username'@'host';
```

That user **can read but not update** the view. This is **indirect but effective** — enforced by permissions, not view definition.

---

## Transaction Control Language (TCL) Commands in SQL

TCL is a component of SQL used to **manage and control changes** made to the data in a table using **DML commands** like `INSERT`, `UPDATE`, and `DELETE`. Each DML operation is considered a **transaction**.

> ⚠️ By default, in MySQL, **autocommit is ON**, meaning any DML command is **immediately and permanently applied** to the database (i.e., committed automatically).

To manage transactions manually (use TCL commands), you need to:

- **Turn off autocommit** explicitly, or
- Use `START TRANSACTION`, which **temporarily disables autocommit** for the session.

**Commands and Their Roles:**

**1. `COMMIT`**

- Makes all changes made during the transaction **permanent**.
- After a `COMMIT`, the changes **cannot be rolled back**.

**2. `ROLLBACK`**

- Undoes all **uncommitted** changes, reverting the table to the **last committed state**.
- You can't roll back changes **after a commit**.

**3. `SAVEPOINT`**

- Marks a **specific point** within a transaction to which you can **later roll back**.
- Useful when making multiple changes but only want to undo **part** of them.
- Used **alongside `ROLLBACK TO SAVEPOINT`**.

**Key Concept:** If you `COMMIT`, then `SAVEPOINT sp1`, then make changes, then again `COMMIT`, then `SAVEPOINT sp2` — you **cannot rollback to `SAVEPOINT sp1` after a commit**.

**Final Notes:**

- After each `COMMIT` or `ROLLBACK`, **autocommit resumes**.
- To manually manage another transaction, you **must run `START TRANSACTION` again**.
- Changes made between `START TRANSACTION` and `COMMIT`/`ROLLBACK` are **temporary**, until committed.

---

## SQL Query Execution Order

1. **`FROM`** – Source tables + joins
2. **`ON`** – Join conditions
3. **`JOIN` Filtering** – Outer join logic
4. **`WHERE`** – Row filtering before grouping
5. **`GROUP BY`** – Grouping rows
6. **`CUBE` / `ROLLUP`** – Optional, for subtotals/grand totals
7. **`AGGREGATE FUNCTIONS`** – Apply per group (or subtotal row)
8. **`HAVING`** – Filters aggregated groups
9. **`SELECT`** – Columns and aggregates selected
10. **`DISTINCT`** – Removes duplicates (if needed)
11. **`ORDER BY`** – Sort result
12. **`LIMIT` / `OFFSET`** – Final row count control

---

## SQL Working Behind the Scenes

An `.sql` file contains SQL commands, which can be executed via a CLI (e.g., MySQL CLI) or GUI (e.g., Workbench), and these tools send the commands to the MySQL Server, which then executes them behind the scenes.

When we work on a production website — like an e-commerce site storing product data in a database — and we're using Express for the backend, we don't use separate `.sql` files for every operation. Instead, we write SQL queries directly in our code or use libraries that help us connect to the database. We first set up a connection to the MySQL server once when our app starts, and then use that connection for all database operations.

### Express + MySQL

```javascript
const express = require("express");
const mysql = require("mysql2");
const app = express();

// Create connection to MySQL
const connection = mysql.createConnection({
  host: "localhost",
  user: "root",
  password: "password",
  database: "ecommerce",
});

connection.connect((err) => {
  if (err) return console.error("DB connection error:", err);
  console.log("Connected to MySQL!");
});

app.get("/products", (req, res) => {
  connection.query("SELECT * FROM products", (error, results) => {
    if (error) {
      res.status(500).json({ error: "Database error" });
    } else {
      res.json(results);
    }
  });
});
```

The `mysql2` library handles sending your SQL query to the MySQL server. When you call `connection.query()`, the library takes your SQL query, sends it to the MySQL server, waits for results, and passes them to your callback function.

This direct approach works but has some challenges: writing raw SQL can be error-prone, and we have to think in two different ways (JavaScript and SQL). That's why ORMs like Prisma are helpful — they let us interact with the database using JavaScript objects and methods.

### Express + Prisma

```javascript
const express = require("express");
const { PrismaClient } = require("@prisma/client");
const app = express();

const prisma = new PrismaClient();

app.get("/products", async (req, res) => {
  try {
    const products = await prisma.product.findMany();
    res.json(products);
  } catch (error) {
    res.status(500).json({ error: "Database error" });
  }
});
```

When we write code like `prisma.product.findMany()`, the Prisma client converts it to the proper SQL query (something like `SELECT * FROM products`) behind the scenes, then sends that SQL to the MySQL server and returns the results to your code.

In both approaches (raw SQL and ORMs), you never need to manually execute `.sql` files or use MySQL Workbench for regular operations. The difference is that with raw SQL you write the actual SQL statements, while with Prisma you write JavaScript code that gets converted to SQL behind the scenes — making your code cleaner and less prone to errors.

**What must be true before running Express+MySQL or Prisma+MySQL code:**

1. **MySQL Server must be installed** on your system.
2. It must be **running** (i.e., listening on port `3306`).
3. The **database must exist**, and the **credentials must be correct**.

**How to make sure MySQL server is running:**

- If installed as a service → starts **automatically** when your system boots.
- If not → start it **manually** via:
  - MySQL Workbench "Start Server"
  - CLI: `sudo service mysql start` (Linux)
  - XAMPP / MAMP / Homebrew (on macOS) etc.

**Summary (Code Behavior):**

For **Express + MySQL (`mysql2` or `mysql`):**

- DB credentials are written **directly** in the code.
- You create a connection using `mysql.createConnection(...)`.
- This code does **not** start the MySQL server — it only tries to connect.

For **Express + Prisma:**

- Prisma reads DB credentials from `.env` via the `DATABASE_URL`.
- No credentials are written in the JS code.
- Prisma uses a `schema.prisma` file to define the model and connection.
- Still requires MySQL server to be **running** in the background.

**Key Points & Comparisons:**

- **MySQL Workbench ≠ Server**: Workbench is just a GUI. If the MySQL server isn't installed, Workbench can't operate.
- If MySQL is installed as a service → it starts automatically when your computer starts.
- If MySQL is NOT installed as a service → you need to manually start the MySQL server each time you want to use it.
- So when you install MySQL and choose the option to install it as a service, you won't need to manually start it after system reboots — it will be ready to accept connections automatically.
- If MySQL is installed as a service and set to auto-start, then Prisma or MySQL code will connect automatically when you run your app. ❌ No need to manually start the server every time.

### MySQL vs MongoDB Atlas (Cloud Hosting Comparison)

**MongoDB + Atlas:**

- Atlas hosts your DB in the cloud. You can connect to it directly using MongoDB Compass or from your backend.
- ✅ No manual installation
- ✅ Easy deployment — DB is already online

**MySQL:**

- ❌ No official cloud host like Atlas
- 🔧 You must **install & manage** MySQL manually (e.g., on DigitalOcean, CPanel)
- ✅ Cloud-managed options **do exist** (e.g., AWS RDS, GCP SQL) but they aren't as seamless as Atlas

---

## IMP Interview Qs

1. Get distinct salaries from the `employees` table.
2. Get all salaries from the `employees` table.
3. Get the 5th highest salary with employee details using offset.
4. Get employee details of the 5th highest salary using `DENSE_RANK()`.
5. Get employee details of those who have the 2nd highest salary using CTE and `DENSE_RANK()`.
6. Rank employees by salary **partitioned by department** using `RANK()`.
7. Find departments **where salaries are duplicated**.
8. Find departments **where all salaries are unique**.
9. Fetch the **2nd highest salary** overall.
10. Find employees with the **2nd highest salary** using window function.
11. Find **duplicate records** based on all columns.
12. Find departments where salaries are all unique (repeated).
13. Find **duplicate salaries** (salary values that occur more than once).
14. Find **unique salary values**.
15. Find employee details where **salary is duplicated**.
16. Find **unique records** based on all columns.
17. Group employee records and count unique combinations (implicitly shows duplicates +1).
18. Get the department with the **highest number of employees**.
19. Find the employee names whose salary is greater than the average salary of their department.
20. **Find the highest salary in each department** without using `MAX()`.
21. **Find employees who earn more than their manager**.
22. **Find employees whose salary is in the top 10% overall** using window functions.
23. **Get employees whose salary is equal to the department average** using `AVG()` over partition.
24. **Find departments with more than one employee having the same salary** (grouping within partitions).
25. **Get departments where the average salary is above the overall average salary**.
26. **Detect salary gaps** — find salaries that are **not consecutive** (e.g., missing jumps).
27. **Find employees whose salary is higher than any other employee in a different department** (use `ALL` or `CROSS JOIN`).

---

## Window Functions & CTEs

> 🔗 This section is the key to many **Interview Qs** above (3, 4, 5, 6, 10, 22, 23). Requires **MySQL 8.0+**.

A **window function** does a calculation across a set of rows related to the current row, **without collapsing them into one row**. Every row stays in the result, and the calculated value is added as an extra column.

```sql
function_name() OVER (
  PARTITION BY column   -- optional: split rows into groups (windows)
  ORDER BY column       -- optional: order inside each group
)
```

- `OVER()` → tells MySQL "this is a window function"
- `PARTITION BY` → like `GROUP BY`, but rows are **not merged**
- `ORDER BY` (inside `OVER`) → decides the order used for ranking/running calculations

### GROUP BY vs Window Functions

```sql
-- GROUP BY → one row per dept (rows collapse)
SELECT dept, AVG(salary) FROM employees GROUP BY dept;

-- Window → every employee row stays, avg is added as a column
SELECT name, dept, salary,
       AVG(salary) OVER (PARTITION BY dept) AS dept_avg
FROM employees;
```

✅ This solves the old problem: "aggregate functions don't let me show other columns like name" — no subquery or GROUP BY needed.

```sql
-- Employees earning more than their department average (Interview Q19)
SELECT * FROM (
  SELECT name, dept, salary,
         AVG(salary) OVER (PARTITION BY dept) AS dept_avg
  FROM employees
) AS t
WHERE salary > dept_avg;
```

⚠️ You **cannot** use a window function directly in `WHERE`, because `WHERE` runs before window functions are calculated. Wrap it in a subquery (as above) or a CTE.

### ROW_NUMBER, RANK, DENSE_RANK

| Salary | ROW_NUMBER | RANK  | DENSE_RANK |
| ------ | ---------- | ----- | ---------- |
| 90000  | 1          | 1     | 1          |
| 80000  | 2          | 2     | 2          |
| 80000  | 3          | 2     | 2          |
| 70000  | 4          | **4** | **3**      |

- **`ROW_NUMBER()`** → Unique number for every row (1, 2, 3, 4), ties get different numbers.
- **`RANK()`** → Ties get the same rank, then **skips** numbers (1, 2, 2, 4).
- **`DENSE_RANK()`** → Ties get the same rank, **no skipping** (1, 2, 2, 3).

```sql
SELECT name, dept, salary,
       ROW_NUMBER() OVER (ORDER BY salary DESC) AS row_num,
       RANK()       OVER (ORDER BY salary DESC) AS rnk,
       DENSE_RANK() OVER (ORDER BY salary DESC) AS dense_rnk
FROM employees;

-- Rank within each department (Interview Q6)
SELECT name, dept, salary,
       RANK() OVER (PARTITION BY dept ORDER BY salary DESC) AS dept_rank
FROM employees;
```

**Which one to use?**

- Nth highest salary (ties should count as one level) → `DENSE_RANK()`
- Delete/remove duplicates, or pick exactly one row → `ROW_NUMBER()`
- Competition-style ranking (gaps allowed) → `RANK()`

### LAG & LEAD

Access a value from a **previous** (`LAG`) or **next** (`LEAD`) row without a self join.

```sql
SELECT name, salary,
       LAG(salary)  OVER (ORDER BY salary) AS prev_salary,
       LEAD(salary) OVER (ORDER BY salary) AS next_salary
FROM employees;
-- First row's prev_salary = NULL, last row's next_salary = NULL

-- Salary gap from the previous salary (Interview Q26)
SELECT salary,
       salary - LAG(salary) OVER (ORDER BY salary) AS gap
FROM employees;
```

### CTE (WITH clause)

A **CTE (Common Table Expression)** is a **temporary named result** that exists only for the one query that follows it. It's like a subquery in `FROM`, but written first, with a name, so it's much easier to read.

```sql
WITH cte_name AS (
  SELECT ...
)
SELECT * FROM cte_name;
```

**2nd highest salary employees (Interview Q5):**

```sql
WITH ranked AS (
  SELECT *, DENSE_RANK() OVER (ORDER BY salary DESC) AS rnk
  FROM employees
)
SELECT * FROM ranked WHERE rnk = 2;
```

**Top 2 earners in each department:**

```sql
WITH ranked AS (
  SELECT *, DENSE_RANK() OVER (PARTITION BY dept ORDER BY salary DESC) AS rnk
  FROM employees
)
SELECT * FROM ranked WHERE rnk <= 2;
```

**Subquery vs CTE:**

- Subquery → written inside the query, gets messy when nested
- CTE → defined on top with a name, readable top-to-bottom, and can be reused in the same query
- Multiple CTEs: `WITH a AS (...), b AS (...) SELECT ...`

**Where window functions fit in execution order:**
`FROM` → `WHERE` → `GROUP BY` → `HAVING` → **window functions** → `SELECT` → `DISTINCT` → `ORDER BY` → `LIMIT`
(That's why they can't be used in `WHERE` or `HAVING`.)
