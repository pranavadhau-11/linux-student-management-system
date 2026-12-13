# Deployment Guide – Linux Student Management System

## 1. Introduction

This guide explains how to deploy the Linux Student Management System on a RHEL 9 virtual machine.

The project uses:

- RHEL 9 – Operating System
- Apache HTTPD – Web Server
- Python 3 – Programming Language
- Flask – Web Framework
- Gunicorn – Application Server
- MySQL – Database Server
- Bash – Database Backup Automation
- systemd – Service Management
- firewalld – Firewall Management
- SELinux – Security Management

## 2. Deployment Workflow

```text
Step 1: Prepare RHEL 9 Server
              |
              v
Step 2: Install Required Packages
              |
              v
Step 3: Configure MySQL Database
              |
              v
Step 4: Create Application User
              |
              v
Step 5: Configure Python Environment
              |
              v
Step 6: Deploy Flask Application
              |
              v
Step 7: Configure Gunicorn Service
              |
              v
Step 8: Configure Apache Reverse Proxy
              |
              v
Step 9: Configure Firewall and SELinux
              |
              v
Step 10: Access Website Through Browser
              |
              v
Step 11: Verify Application and Database
              |
              v
Step 12: Configure Database Backup
```

## 3. Step 1 – Prepare RHEL 9 Server

Log in to the RHEL virtual machine.

Check the operating system:

```bash
cat /etc/redhat-release
```

Update the system:

```bash
sudo dnf update -y
```

Install required packages:

```bash
sudo dnf install -y httpd python3 python3-pip python3-devel gcc mysql-devel policycoreutils-python-utils firewalld wget
```

Start Apache and firewall:

```bash
sudo systemctl enable --now httpd
sudo systemctl enable --now firewalld
```

## 4. Step 2 – Install MySQL Server

Install the MySQL Community repository:

```bash
sudo dnf install -y https://repo.mysql.com/mysql84-community-release-el9-4.noarch.rpm
```

Install MySQL Server:

```bash
sudo dnf install -y mysql-community-server
```

Start MySQL:

```bash
sudo systemctl enable --now mysqld
```

Find the temporary root password:

```bash
sudo grep 'temporary password' /var/log/mysqld.log
```

Log in:

```bash
mysql -u root -p
```

Change the root password:

```sql
ALTER USER 'root'@'localhost'
IDENTIFIED BY 'YOUR_STRONG_PASSWORD';
```

## 5. Step 3 – Configure MySQL Database

Create the database:

```sql
CREATE DATABASE student_portal;
```

Create the application user:

```sql
CREATE USER 'studentapp'@'localhost'
IDENTIFIED BY 'YOUR_APP_PASSWORD';
```

Grant permissions:

```sql
GRANT SELECT, INSERT, UPDATE, DELETE
ON student_portal.*
TO 'studentapp'@'localhost';
```

Create the student table:

```sql
USE student_portal;

CREATE TABLE students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    course VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

Verify:

```sql
SHOW TABLES;
SELECT * FROM students;
EXIT;
```

## 6. Step 4 – Create Application User

Create a dedicated Linux user:

```bash
sudo useradd --system --create-home \
--home-dir /opt/student-portal \
--shell /sbin/nologin studentapp
```

Create application directories
