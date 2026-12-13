# System Architecture – Linux Student Management System

## 1. Project Overview

The Linux Student Management System is a web-based application developed using Python, Flask, Apache HTTP Server, MySQL and Bash scripting.

The project demonstrates how multiple Linux server components work together to host and manage a web application on a RHEL 9 virtual machine.

The system allows users to:
- Add new student records.
- View existing student records.
- Store student information in MySQL.
- Access the application through a web browser.
- Automatically back up the MySQL database using Bash scripting.

## 2. System Architecture

### Architecture Diagram

```text
                  CLIENT SIDE
              +------------------+
              |  Student / User  |
              |   Web Browser    |
              +--------+---------+
                       |
                       | HTTP Request
                       | Port 80
                       |
              +--------v---------+
              |   APACHE HTTPD   |
              |   Web Server     |
              | Reverse Proxy    |
              +--------+---------+
                       |
                       | ProxyPass
                       | localhost:8000
                       |
              +--------v---------+
              |  GUNICORN SERVER |
              | Python + Flask   |
              | Application      |
              +--------+---------+
                       |
                       | SQL Queries
                       | localhost:3306
                       |
              +--------v---------+
              |   MYSQL SERVER   |
              | student_portal   |
              |    Database      |
              +------------------+

                       |
                       | Database Export
                       |
              +--------v---------+
              |  BASH BACKUP     |
              |     SCRIPT       |
              +--------+---------+
                       |
                       | Compressed SQL
                       |
              +--------v---------+
              | BACKUP STORAGE   |
              | /var/backups/    |
              | student-portal/  |
              +------------------+
```

## 3. Architecture Components

| Component | Purpose |
|---|---|
| RHEL 9 | Linux server operating system |
| Apache HTTPD | Receives browser requests and acts as a reverse proxy |
| Python 3 | Runs application code |
| Flask | Handles application logic and HTTP routes |
| Gunicorn | Runs the Flask application |
| MySQL | Stores student information |
| Bash | Automates database backups |
| systemd | Manages automatic application startup |
| firewalld | Controls network access |
| SELinux | Provides mandatory access control |

## 4. Request Flow

When a user accesses the Student Management System, the following process takes place:

1. Student opens the website using the RHEL virtual machine IP address.
2. Apache receives the HTTP request on port 80.
3. Apache forwards the request to Gunicorn through the reverse proxy.
4. Gunicorn runs the Flask application on localhost port 8000.
5. Flask processes the request.
6. Flask connects to MySQL on localhost port 3306.
7. MySQL retrieves or stores student information.
8. Flask sends the response back through Gunicorn.
9. Apache delivers the response to the browser.

### Data Flow

**Browser → Apache → Gunicorn → Flask → MySQL**

## 5. Database Architecture

**Database Name:** student_portal

**Table Name:** students

| Column | Data Type | Description |
|---|---|---|
| id | INT | Unique student ID |
| name | VARCHAR(100) | Student name |
| email | VARCHAR(150) | Student email |
| course | VARCHAR(100) | Student course |
| created_at | TIMESTAMP | Record creation time |

## 6. Application Deployment Architecture

The Flask application is deployed inside:

```text
/opt/student-portal/
│
├── app/
│   └── app.py
│
├── venv/
│
└── logs/
```

The application runs using a dedicated Linux system user named `studentapp`.

Gunicorn runs as a systemd service:

```text
/etc/systemd/system/student-portal.service
```

The application starts automatically when the Linux server boots.

## 7. Apache Reverse Proxy Architecture

Apache acts as the front-end web server.

Configuration file:

```text
/etc/httpd/conf.d/student-portal.conf
```

Apache forwards incoming HTTP requests to:

```text
http://127.0.0.1:8000/
```

This architecture prevents users from directly accessing the Gunicorn application port.

## 8. Database Backup Architecture

A Bash backup script exports the MySQL database into a compressed SQL backup file.

**Backup Source:**

```text
MySQL Database
student_portal
```

**Backup Destination:**

```text
/var/backups/student-portal/
```

**Backup Process:**

```text
MySQL Database
      |
      v
mysqldump
      |
      v
SQL Backup File
      |
      v
gzip Compression
      |
      v
Backup Storage
```

Remote backup storage can be added in future enhancements.

## 9. Security Architecture

The project implements the following security practices:

- Dedicated Linux application user instead of root.
- Separate MySQL application account.
- Database credentials stored outside Python source code.
- Restricted permissions on environment and backup files.
- Firewall configuration using firewalld.
- SELinux configuration for Apache reverse proxy communication.
- Parameterized SQL queries to help prevent SQL injection.

## 10. Technologies Used

- Operating System: RHEL 9
- Web Server: Apache HTTPD
- Programming Language: Python 3
- Framework: Flask
- Application Server: Gunicorn
- Database: MySQL 8.4
- Scripting: Bash
- Service Management: systemd
- Security: SELinux and firewalld
- Virtualization: VirtualBox

## 11. Future Enhancements

- Automated backup scheduling using cron.
- Remote database backup storage.
- HTTPS configuration using SSL certificates.
- Student record update and delete functionality.
- Application monitoring and log management.
- Database restoration automation.

## 12. Conclusion

This project demonstrates practical Linux server administration and web application deployment.

It integrates Apache reverse proxy configuration, Python application deployment, MySQL database management, systemd service management, firewall configuration, SELinux security and Bash database backup automation into one working project.
