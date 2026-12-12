
# Module 02: MySQL Database Configuration

## 1. Overview

This module focuses on installing and configuring MySQL 8.4 on a RHEL 9 Linux server.

The MySQL database acts as the backend storage system for the Student Management System. It stores student information such as name, email address, course and registration date.

## 2. Technologies Used

- Operating System: RHEL 9
- Database Server: MySQL 8.4
- Database Language: SQL
- Application User: studentapp
- Database Name: student_portal

## 3. Problem Statement

A Student Management System requires a reliable database to store and manage student information.

Without a database:
- Student records cannot be stored permanently.
- Application data cannot be managed efficiently.
- Student information cannot be retrieved dynamically.
- The Flask application cannot communicate with a backend database.

## 4. Solution

MySQL 8.4 is configured as the backend database.

The configuration includes:

- Installing MySQL Server.
- Starting and enabling the MySQL service.
- Creating the student_portal database.
- Creating a dedicated application user.
- Assigning database permissions.
- Creating the students table.
- Inserting sample student records.
- Verifying database connectivity and records.

## 5. Install MySQL Server

Install the official MySQL Community repository:

```bash
sudo dnf install -y https://repo.mysql.com/mysql84-community-release-el9-4.noarch.rpm
```

Install MySQL Server:

```bash
sudo dnf install -y mysql-community-server
```

## 6. Start and Enable MySQL

Start MySQL and configure automatic startup:

```bash
sudo systemctl enable --now mysqld
```

Check service status:

```bash
sudo systemctl status mysqld
```

Expected result:

```text
Active: active (running)
```

## 7. Secure MySQL Root Account

Find the temporary root password:

```bash
sudo grep 'temporary password' /var/log/mysqld.log
```

Login to MySQL:

```bash
mysql -u root -p
```

Change the root password:

```sql
ALTER USER 'root'@'localhost'
IDENTIFIED BY 'Your_Strong_Password';
```

Use your own strong password.

## 8. Create Student Database

Create the database:

```sql
CREATE DATABASE student_portal;
```

Verify database creation:

```sql
SHOW DATABASES;
```

Select the database:

```sql
USE student_portal;
```

## 9. Create Application User

Create a separate database user for the Flask application.

```sql
CREATE USER 'studentapp'@'localhost'
IDENTIFIED BY 'Your_Application_Password';
```

Grant required permissions:

```sql
GRANT SELECT, INSERT, UPDATE, DELETE
ON student_portal.*
TO 'studentapp'@'localhost';
```

Verify permissions:

```sql
SHOW GRANTS FOR 'studentapp'@'localhost';
```

**Security Note:** The application uses a dedicated database account instead of the MySQL root account.

## 10. Create Students Table

Select the database:

```sql
USE student_portal;
```

Create the students table:

```sql
CREATE TABLE students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    course VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

Verify table creation:

```sql
SHOW TABLES;
```

Check table structure:

```sql
DESCRIBE students;
```

## 11. Insert Sample Student Records

Insert sample data:

```sql
INSERT INTO students (name, email, course)
VALUES
('Rahul Sharma', 'rahul@example.com', 'Linux Administration'),
('Priya Patil', 'priya@example.com', 'Cloud Computing'),
('Amit Kumar', 'amit@example.com', 'DevOps');
```

Display records:

```sql
SELECT * FROM students;
```

Expected result:

| ID | Name | Email | Course |
|---|---|---|---|
| 1 | Rahul Sharma | rahul@example.com | Linux Administration |
| 2 | Priya Patil | priya@example.com | Cloud Computing |
| 3 | Amit Kumar | amit@example.com | DevOps |

## 12. Test Application Database User

Exit the root MySQL session:

```sql
EXIT;
```

Login using the application user:

```bash
mysql -u studentapp -p student_portal
```

Check student records:

```sql
SELECT * FROM students;
```

This confirms that the application user can access the project database.

## 13. Database Architecture

The database follows this structure:

```text
MySQL Server
    |
    └── student_portal
            |
            └── students
                    |
                    ├── id
                    ├── name
                    ├── email
                    ├── course
                    └── created_at
```

## 14. Application Integration

The Flask application connects to MySQL using:

- Host: localhost
- Database: student_portal
- Username: studentapp
- Password: Stored in environment variables
- Python Library: mysql-connector-python

The Flask application performs:

- INSERT: Add new student records.
- SELECT: Display student records.

## 15. Troubleshooting

### Problem 1: MySQL service is not running

Solution:

```bash
sudo systemctl start mysqld
sudo systemctl status mysqld
```

### Problem 2: Access denied for MySQL user

Solution:

```sql
SHOW GRANTS FOR 'studentapp'@'localhost';
```

Verify the username, password and granted privileges.

### Problem 3: Database does not exist

Solution:

```sql
SHOW DATABASES;
CREATE DATABASE student_portal;
```

### Problem 4: Cannot connect to MySQL server

Check service status:

```bash
sudo systemctl status mysqld
```

Check MySQL error logs:

```bash
sudo journalctl -u mysqld -n 50
```

## 16. Important Commands

| Command | Purpose |
|---|---|
| systemctl status mysqld | Check MySQL service |
| SHOW DATABASES | Display databases |
| USE student_portal | Select database |
| SHOW TABLES | Display tables |
| DESCRIBE students | Check table structure |
| SELECT * FROM students | Display student records |
| SHOW GRANTS | Check user permissions |

## 17. Advantages

- Centralized student data storage.
- Reliable database management.
- Dedicated application user for better security.
- Easy integration with Python Flask.
- Structured storage using SQL tables.
- Supports future application expansion.

## 18. Module Outcome

Successfully installed and configured MySQL 8.4 on RHEL 9.

Created the student_portal database, configured application-level database permissions, created the students table and inserted sample student records.

The database is now ready for integration with the Python Flask application.

---

**Next Module:** 03 - Python Flask Application

