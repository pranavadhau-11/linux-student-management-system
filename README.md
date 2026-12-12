# Linux-Based Student Management System

**A Practical Linux Server Administration and Web Application Deployment Project**

## 1. Project Overview

This project demonstrates the deployment of a Student Management System on RHEL 9 Linux using Python Flask, Apache HTTP Server, Gunicorn and MySQL.

The application allows users to add student information and view student records through a web browser.

Apache works as a reverse proxy and forwards client requests to the Flask application. Flask processes the requests and communicates with the MySQL database.

The project also covers Linux server administration, systemd service management, Firewall configuration and SELinux security.

## 2. Project Objectives

- Deploy a Python Flask web application on Linux.
- Configure Apache as a web server and reverse proxy.
- Integrate Flask with MySQL.
- Configure Gunicorn as the application server.
- Manage application services using systemd.
- Configure Linux Firewall and SELinux.
- Implement database backup automation.

## 3. Project Architecture

```text
              Client Browser
                    |
                    |
              HTTP Request
                Port 80
                    |
                    v
          Apache HTTP Server
             (Reverse Proxy)
                    |
                    |
             Port 8000
                    |
                    v
            Gunicorn Server
                    |
                    v
             Python Flask
                    |
                    |
              MySQL Database
               Port 3306
                    |
                    v
             Student Records

          Database Backup Script
                    |
                    v
             Compressed Backup
```

## 4. Technologies Used

| Technology | Purpose |
|---|---|
| RHEL 9 | Linux Operating System |
| Apache HTTP Server | Web Server |
| Python 3 | Application Development |
| Flask | Web Framework |
| Gunicorn | Application Server |
| MySQL 8.4 | Database Management |
| Bash | Automation |
| systemd | Service Management |
| Firewalld | Firewall Management |
| SELinux | Security Management |
| VirtualBox | Virtualization |

## 5. Project Modules

### Module 01 – Linux Server Setup
- RHEL 9 installation and verification.
- System updates using DNF.
- Required package installation.
- Apache and Firewall service management.

### Module 02 – MySQL Database Configuration
- MySQL server installation.
- Database creation.
- Database user management.
- Student table creation.
- SQL queries and sample records.

### Module 03 – Python Flask Application
- Python virtual environment.
- Flask application setup.
- MySQL connectivity.
- Add and display student records.
- Application health check.

### Module 04 – Apache Web Server Configuration
- Apache installation.
- VirtualHost configuration.
- Reverse proxy configuration.
- Access and error log management.
- Website testing.

### Module 05 – systemd Service Management
- Custom systemd service creation.
- Automatic application startup.
- Service monitoring.
- Journal log monitoring.

### Module 06 – Firewall Management
- Firewalld service management.
- HTTP service configuration.
- Firewall rule verification.

### Module 07 – SELinux Configuration
- SELinux status verification.
- Apache network connection permission.
- SELinux Boolean management.

### Module 08 – Database Backup
- MySQL database export.
- Compressed SQL backup.
- Backup storage management.
- Backup verification and restoration.

### Module 09 – Troubleshooting
- Apache service troubleshooting.
- Flask application errors.
- MySQL connection problems.
- Reverse proxy troubleshooting.
- Firewall and SELinux issues.

## 6. Application Features

- Add new student records.
- Display student records.
- Store student details in MySQL.
- Access the application through Apache.
- Flask application runs through Gunicorn.
- Database connectivity verification.

## 7. Important Linux Commands

```bash
# Check Linux version
cat /etc/redhat-release

# Check Apache
sudo systemctl status httpd

# Check MySQL
sudo systemctl status mysqld

# Check application
sudo systemctl status student-portal

# View application logs
sudo journalctl -u student-portal -f

# Test Apache configuration
sudo apachectl configtest

# Check Firewall
sudo firewall-cmd --list-all

# Check SELinux
sestatus

# Test application
curl http://localhost
```

## 8. Deployment

The application is deployed on a RHEL 9 virtual machine.

Apache listens on HTTP port 80 and forwards incoming requests to Gunicorn running on localhost port 8000.

MySQL stores the student information.

Refer to `documentation/deployment-guide.md` for detailed deployment instructions.

## 9. Screenshots

The screenshots folder contains implementation evidence, including:

- Linux server information.
- Apache service status.
- MySQL database and student records.
- Flask web application.
- Apache reverse proxy.
- systemd service status.
- Firewall configuration.
- Database backup verification.

## 10. Learning Outcomes

Through this project, I gained practical experience in:

- Linux server administration.
- Package and service management.
- Apache web server configuration.
- Python application deployment.
- MySQL database administration.
- Reverse proxy configuration.
- systemd service management.
- Firewall and SELinux configuration.
- Linux troubleshooting.

## 11. Author

**Name:** Your Name

**GitHub:** https://github.com/YOUR-USERNAME

**Project:** Linux-Based Student Management System

