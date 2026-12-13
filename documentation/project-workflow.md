# Project Workflow – Linux Student Management System

## 1. Project Overview

The Linux Student Management System is a web-based application hosted on a RHEL 9 Linux server.

The project integrates Apache HTTP Server, Python Flask, Gunicorn, MySQL and Bash scripting to provide student record management and database backup functionality.

This document explains how the complete system works and how different components communicate with each other.

## 2. Complete Project Workflow

### System Workflow Diagram

```text
              START
                |
                v
       User Opens Web Browser
                |
                v
       Enter RHEL Server IP
                |
                v
       Apache HTTP Server
          (Port 80)
                |
                v
        Apache Reverse Proxy
                |
                v
       Gunicorn Application
          (Port 8000)
                |
                v
        Python Flask App
                |
                v
       Process User Request
                |
          +-----+------+
          |            |
          v            v
      View Records   Add Student
          |            |
          |            v
          |       Validate Input
          |            |
          |            v
          |       INSERT Query
          |            |
          +-----+------+
                |
                v
          MySQL Database
          (Port 3306)
                |
                v
        Student Records
                |
                v
        Flask Response
                |
                v
         Gunicorn Server
                |
                v
         Apache HTTPD
                |
                v
          Web Browser
                |
                v
         Display Results
                |
                v
               END
```

## 3. Step-by-Step Working Process

### Step 1 – User Access

The student or user opens a web browser and enters the RHEL virtual machine IP address.

Example:

```text
http://192.168.1.105
```

The browser sends an HTTP request to the Linux server on port 80.

### Step 2 – Apache HTTP Server

Apache receives the incoming HTTP request.

Apache works as the front-end web server and reverse proxy.

Configuration file:

```text
/etc/httpd/conf.d/student-portal.conf
```

Apache forwards the request to the Flask application.

### Step 3 – Gunicorn Application Server

Gunicorn receives the forwarded request from Apache.

Application address:

```text
127.0.0.1:8000
```

Gunicorn runs the Flask application and manages incoming application requests.

### Step 4 – Python Flask Application

Flask processes the request received through Gunicorn.

The application provides two main operations:

1. Display existing student records.
2. Add new student records.

Application location:

```text
/opt/student-portal/app/app.py
```

### Step 5 – User Input Validation

When a user adds a new student, Flask receives the submitted form data.

The application checks:

- Student name.
- Email address.
- Course name.

If any required field is missing, the application returns an error.

### Step 6 – MySQL Database Communication

Flask communicates with MySQL using the MySQL Connector for Python.

Database connection:

```text
Host: localhost
Port: 3306
Database: student_portal
Table: students
```

For adding a student, Flask executes a parameterized SQL INSERT query.

```sql
INSERT INTO students (name, email, course)
VALUES (%s, %s, %s);
```

For displaying records:

```sql
SELECT id, name, email, course, created_at
FROM students
ORDER BY id DESC;
```

### Step 7 – Database Storage

MySQL stores the submitted student information inside the students table.

The database contains:

| Column | Purpose |
|---|---|
| id | Unique
