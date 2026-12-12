# Module 09: Troubleshooting Solutions

## 1. Overview

This module contains troubleshooting procedures and solutions for common errors encountered during the deployment and administration of the Linux Student Management System.

**Project Environment:**
- Operating System: RHEL 9
- Web Server: Apache HTTP Server
- Application: Python Flask
- Application Server: Gunicorn
- Database: MySQL 8.4
- Service Management: systemd
- Firewall: firewalld
- Security: SELinux
- Backup: Bash Shell Script

---

## 2. Apache Web Server Issues

### Problem 1: Apache Service Not Starting

**Error:**
```text
Job for httpd.service failed.
```

**Possible Causes:**
- Incorrect Apache configuration.
- Port 80 already in use.
- Missing configuration files.

**Solution:**

Check Apache service:

```bash
sudo systemctl status httpd
```

Check configuration syntax:

```bash
sudo apachectl configtest
```

Check port 80:

```bash
sudo ss -tulnp | grep :80
```

Restart Apache:

```bash
sudo systemctl restart httpd
```

Verify:

```bash
sudo systemctl status httpd
```

### Problem 2: Website Not Opening in Browser

**Possible Causes:**
- Apache service is stopped.
- Firewall blocks HTTP traffic.
- Incorrect VM IP address.
- VirtualBox network configuration issue.

**Solution:**

Check Apache:

```bash
sudo systemctl is-active httpd
```

Allow HTTP service:

```bash
sudo firewall-cmd --permanent --add-service=http
sudo firewall-cmd --reload
```

Find server IP:

```bash
hostname -I
```

Test locally:

```bash
curl http://127.0.0.1
```

Open the VM IP address in the browser:

```text
http://YOUR-VM-IP
```

---

## 3. MySQL Database Issues

### Problem 3: MySQL Service Not Running

**Error:**
```text
Unit mysqld.service could not be found.
```

**Possible Causes:**
- MySQL Server is not installed.
- Incorrect service name.
- MySQL installation failed.

**Solution:**

Check installation:

```bash
mysql --version
```

Check service:

```bash
sudo systemctl status mysqld
```

Start MySQL:

```bash
sudo systemctl start mysqld
```

Enable at boot:

```bash
sudo systemctl enable mysqld
```

### Problem 4: Access Denied for MySQL User

**Error:**
```text
ERROR 1045 (28000): Access denied for user
```

**Possible Causes:**
- Incorrect username or password.
- Incorrect MySQL user permissions.
- Application connecting with the wrong credentials.

**Solution:**

Login as root:

```bash
mysql -u root -p
```

Check database users:

```sql
SELECT user, host FROM mysql.user;
```

Check application privileges:

```sql
SHOW GRANTS FOR 'studentapp'@'localhost';
```

If required, grant application permissions:

```sql
GRANT SELECT, INSERT, UPDATE, DELETE
ON student_portal.*
TO 'studentapp'@'localhost';
```

### Problem 5: Database Does Not Exist

**Error:**
```text
ERROR 1049 (42000): Unknown database 'student_portal'
```

**Solution:**

Login to MySQL:

```bash
mysql -u root -p
```

Check databases:

```sql
SHOW DATABASES;
```

Create database if missing:

```sql
CREATE DATABASE student_portal;
```

Verify:

```sql
SHOW DATABASES;
```

---

## 4. Python Flask Application Issues

### Problem 6: Flask Module Not Found

**Error:**
```text
ModuleNotFoundError: No module named 'flask'
```

**Possible Causes:**
- Flask is not installed.
- Incorrect Python environment.
- Virtual environment is not being used.

**Solution:**

Activate virtual environment:

```bash
source /opt/student-portal/venv/bin/activate
```

Install dependencies:

```bash
pip install -r requirements.txt
```

Verify Flask:

```bash
pip show Flask
```

### Problem 7: Python Cannot Connect to MySQL

**Error:**
```text
Database connection error
```

**Possible Causes:**
- MySQL service is stopped.
- Incorrect database credentials.
- MySQL Connector is missing.
- Database permissions are insufficient.

**Solution:**

Check MySQL:

```bash
sudo systemctl status mysqld
```

Check Python connector:

```bash
pip show mysql-connector-python
```

Check environment configuration:

```bash
sudo cat /etc/student-portal.env
```

Do not share or publish the password displayed in this file.

Test database connection using the application health endpoint:

```bash
curl http://127.0.0.1:8000/health
```

---

## 5. Gunicorn and systemd Issues

### Problem 8: Student Portal Service Failed

**Error:**
```text
student-portal.service failed
```

**Possible Causes:**
- Incorrect service configuration.
- Gunicorn is missing.
- Incorrect application path.
- Environment file is missing.

**Solution:**

Check service status:

```bash
sudo systemctl status student-portal
```

Check logs:

```bash
sudo journalctl -u student-portal -n 50
```

Reload systemd:

```bash
sudo systemctl daemon-reload
```

Restart service:

```bash
sudo systemctl restart student-portal
```

Verify:

```bash
sudo systemctl is-active student-portal
```

### Problem 9: Port 8000 Already in Use

**Error:**
```text
Address already in use
```

**Possible Causes:**
- Another application is using port 8000.
- An old Gunicorn process is still running.

**Solution:**

Check port:

```bash
sudo ss -tulnp | grep :8000
```

Check application service:

```bash
sudo systemctl status student-portal
```

Stop the service before investigating conflicting processes:

```bash
sudo systemctl stop student-portal
```

After resolving the conflict, start it again:

```bash
sudo systemctl start student-portal
```

---

## 6. Apache Reverse Proxy Issues

### Problem 10: Apache Returns 503 Service Unavailable

**Possible Causes:**
- Gunicorn is not running.
- Flask application is unavailable.
- Apache cannot connect to port 8000.

**Solution:**

Check Gunicorn service:

```bash
sudo systemctl status student-portal
```

Check port 8000:

```bash
sudo ss -tulnp | grep :8000
```

Test Flask locally:

```bash
curl http://127.0.0.1:8000/health
```

Check Apache proxy modules:

```bash
sudo httpd -M | grep proxy
```

Check Apache configuration:

```bash
sudo apachectl configtest
```

Restart Apache:

```bash
sudo systemctl restart httpd
```

---

## 7. Firewall Issues

### Problem 11: Website Blocked by Firewall

**Possible Causes:**
- HTTP service is not allowed.
- Firewall rules are not reloaded.
- Incorrect firewall zone.

**Solution:**

Check firewall:

```bash
sudo systemctl status firewalld
```

List allowed services:

```bash
sudo firewall-cmd --list-services
```

Allow HTTP:

```bash
sudo firewall-cmd --permanent --add-service=http
```

Reload firewall:

```bash
sudo firewall-cmd --reload
```

Verify:

```bash
sudo firewall-cmd --list-services
```

---

## 8. SELinux Issues

### Problem 12: Apache Cannot Connect to Flask Application

**Possible Causes:**
- SELinux blocks Apache network connections.
- Required SELinux boolean is disabled.

**Solution:**

Check SELinux status:

```bash
getenforce
```

Check boolean:

```bash
getsebool httpd_can_network_connect
```

Allow Apache network connections:

```bash
sudo setsebool -P httpd_can_network_connect 1
```

Verify:

```bash
getsebool httpd_can_network_connect
```

Expected result:

```text
httpd_can_network_connect --> on
```

---

## 9. Database Backup Issues

### Problem 13: Database Backup Failed

**Possible Causes:**
- MySQL service is stopped.
- Incorrect database credentials.
- `mysqldump` is missing.
- Backup directory permissions are incorrect.

**Solution:**

Check MySQL:

```bash
sudo systemctl status mysqld
```

Check mysqldump:

```bash
mysqldump --version
```

Check backup directory:

```bash
sudo ls -ld /var/backups/student-portal
```

Check backup script:

```bash
sudo bash -n database-backup.sh
```

Execute backup:

```bash
sudo bash database-backup.sh
```

### Problem 14: Backup File Not Found

**Possible Causes:**
- Backup script did not complete.
- Incorrect backup directory.
- Backup creation failed.

**Solution:**

Check directory:

```bash
sudo ls -lh /var/backups/student-portal/
```

Check backup logs:

```bash
sudo tail -50 /var/log/student-portal/backup.log
```

Search backup files:

```bash
sudo find /var/backups/student-portal/ -type f -name "*.sql.gz"
```

### Problem 15: Backup Restoration Failed

**Possible Causes:**
- Corrupted backup archive.
- Incorrect MySQL credentials.
- Target database does not exist.

**Solution:**

Validate compressed archive:

```bash
gzip -t backup_file.sql.gz
```

Create a test database:

```sql
CREATE DATABASE student_portal_test;
```

Restore into the test database:

```bash
gunzip -c backup_file.sql.gz | mysql -u root -p student_portal_test
```

Verify restored records:

```sql
USE student_portal_test;
SELECT * FROM students;
```

---

## 10. General Linux Troubleshooting Commands

| Purpose | Command |
|---|---|
| Check IP address | `ip addr` |
| Check network | `ping -c 4 8.8.8.8` |
| Check listening ports | `ss -tulnp` |
| Check disk usage | `df -h` |
| Check memory | `free -h` |
| Check running processes | `ps aux` |
| Check service status | `systemctl status SERVICE` |
| View system logs | `journalctl -xe` |
| Check SELinux | `getenforce` |
| Check firewall | `firewall-cmd --list-all` |

---

## 11. Troubleshooting Best Practices

1. Check service status before changing configurations.
2. Read system logs to identify the actual error.
3. Validate configuration files before restarting services.
4. Verify network connectivity and listening ports.
5. Check Linux file permissions.
6. Verify firewall and SELinux settings.
7. Maintain database backups before performing recovery operations.
8. Test all changes before applying them to a production server.

---

## 12. Conclusion

This troubleshooting module demonstrates practical Linux server administration and problem-solving skills.

It covers common errors related to Apache, MySQL, Python Flask, Gunicorn, systemd, Firewall, SELinux and database backup.

**Skills Demonstrated:**
- Linux Troubleshooting
- Service Management
- Web Server Administration
- Database Administration
- Network Troubleshooting
- Firewall Management
- SELinux Configuration
- Backup and Recovery

**Project:** Linux Student Management System  
**Module:** 09 – Troubleshooting and Solutions  
**Platform:** RHEL 9
