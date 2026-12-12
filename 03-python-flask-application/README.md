# Module 03: Python Flask Application

## 1. Overview

This module focuses on developing a Student Management System using Python Flask.

Flask is a lightweight Python web framework used to build web applications. In this project, Flask handles student information submitted through the website and communicates with the MySQL database.

The application allows users to:
- Add new student records.
- View existing student records.
- Store student information in MySQL.
- Check application and database connectivity.

## 2. Technologies Used

| Technology | Purpose |
|---|---|
| Python 3 | Application development |
| Flask | Web application framework |
| Gunicorn | Python application server |
| MySQL Connector | Database connectivity |
| MySQL 8.4 | Data storage |
| RHEL 9 | Linux server environment |

## 3. Problem Statement

A Student Management System needs an application layer to process user requests and communicate with the MySQL database.

Without an application:
- Users cannot add student records through a website.
- Database operations require manual SQL commands.
- Student information cannot be displayed dynamically.
- Browser requests cannot directly interact with the database.

## 4. Solution

Developed a Python Flask application that connects to MySQL and provides a web interface for managing student records.

The application uses Flask routes to process requests and MySQL Connector to execute database operations.

## 5. Project Structure

```text
03-python-flask-application/
│
├── app.py
├── requirements.txt
└── README.md
```

## 6. Application Features

### Add Student Records
- Accepts student name.
- Accepts email address.
- Accepts course name.
- Stores submitted information in MySQL.

### View Student Records
- Retrieves student information from MySQL.
- Displays records in an HTML table.
- Shows student ID and registration date.

### Database Connectivity
- Connects Flask to MySQL.
- Uses a dedicated database user.
- Reads database credentials from environment variables.

### Health Check
- Provides a `/health` endpoint.
- Checks application and MySQL connectivity.

## 7. Install Required Python Packages

Create a Python virtual environment:

```bash
python3 -m venv venv
```

Activate it:

```bash
source venv/bin/activate
```

Install dependencies:

```bash
pip install -r requirements.txt
```

## 8. Required Dependencies

The `requirements.txt` file contains:

```text
Flask
gunicorn
mysql-connector-python
```

## 9. Database Configuration

The Flask application connects to the following MySQL database:

| Parameter | Value |
|---|---|
| Host | localhost |
| Database | student_portal |
| Username | studentapp |
| Password | Environment variable |

Database credentials are maintained outside the Python source code.

Environment variables:

```text
DB_HOST=localhost
DB_USER=studentapp
DB_PASSWORD=Your_Application_Password
DB_NAME=student_portal
```

## 10. Application Execution

The application is deployed using Gunicorn.

Example command:

```bash
gunicorn --workers 3 --bind 127.0.0.1:8000 app:app
```

Check application health:

```bash
curl http://127.0.0.1:8000/health
```

Expected output:

```text
Application is running and MySQL connection is successful.
```

## 11. Application Workflow

```text
User / Browser
      |
      v
Apache Web Server
      |
      v
Gunicorn Server
      |
      v
Python Flask Application
      |
      v
MySQL Connector
      |
      v
MySQL Database
      |
      v
Student Records
```

## 12. Important Flask Routes

| Route | Method | Function |
|---|---|---|
| `/` | GET | Display student records |
| `/add` | POST | Add new student |
| `/health` | GET | Check application and database health |

## 13. Database Operations

The application performs the following SQL operations:

**INSERT:** Adds new student records.

**SELECT:** Retrieves existing student records.

Parameterized SQL queries are used for inserting student information to help prevent SQL injection.

## 14. Error Handling

The application includes basic database error handling.

Common issues:

- MySQL connection failure.
- Incorrect database credentials.
- Missing database or table.
- Duplicate email address.
- Application service failure.

## 15. Security Practices

- Uses a dedicated MySQL application user.
- Avoids using the MySQL root account in Python.
- Stores database credentials in an environment file.
- Uses parameterized SQL queries.
- Runs the application using a dedicated Linux service account.

## 16. Module Outcome

Successfully developed a Python Flask application integrated with MySQL.

The application can add and display student records through a web interface and provides a health-check endpoint to verify database connectivity.

The application is ready to be deployed behind Apache HTTP Server using Gunicorn.

---

**Next Module:** 04 - Apache Web Server Configuration

**Project:** Linux Student Management System using Python, Flask, Apache and MySQL.
