# Module 08: MySQL Database Backup Configuration

## 1. Overview

This module implements an automated MySQL database backup system using Bash scripting on RHEL 9.

The backup system protects student records stored in the `student_portal` database by creating compressed SQL backup files.

**Project Details:**
- Operating System: RHEL 9
- Database: MySQL 8.4
- Database Name: `student_portal`
- Backup Tool: `mysqldump`
- Compression Tool: `gzip`
- Automation: Bash Shell Script
- Backup Location: `/var/backups/student-portal`
- Log Location: `/var/log/student-portal/backup.log`

## 2. Problem Statement

Student information is stored in a MySQL database. If the database is accidentally deleted, corrupted, or the server experiences a failure, important student records may be lost.

Manually creating database backups regularly is time-consuming and may be forgotten.

## 3. Solution

A Bash automation script (`database-backup.sh`) is implemented to simplify database backup management.

The script performs the following operations:

1. Checks root privileges.
2. Creates backup and log directories.
3. Checks MySQL service status.
4. Verifies required commands.
5. Exports the MySQL database using `mysqldump`.
6. Compresses the SQL backup using `gzip`.
7. Validates the backup archive.
8. Records backup activity in a log file.
9. Removes backup files older than seven days.
10. Displays backup completion information.

## 4. Backup Architecture

```text
MySQL Database
      |
      v
student_portal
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
Compressed Backup
      |
      v
/var/backups/student-portal/
      |
      v
Backup Verification
      |
      v
Log File
/var/log/student-portal/backup.log
```

## 5. Required Directories

Create the backup and log directories:

```bash
sudo mkdir -p /var/backups/student-portal

sudo mkdir -p /var/log/student-portal
```

Configure permissions:

```bash
sudo chmod 700 /var/backups/student-portal

sudo chmod 750 /var/log/student-portal
```

## 6. Backup Script Configuration

File Name: `database-backup.sh`

The script uses the following configuration:

| Parameter | Description |
|---|---|
| DB_NAME | MySQL database name |
| DB_USER | MySQL backup user |
| BACKUP_DIR | Backup storage directory |
| LOG_DIR | Log storage directory |
| LOG_FILE | Backup activity log |
| DATE | Timestamp for backup filename |

Example backup filename:

```text
student_portal_2026-12-13_10-30-00.sql.gz
```

## 7. Execute the Backup Script

Provide execute permission:

```bash
chmod +x database-backup.sh
```

Run the script:

```bash
sudo ./database-backup.sh
```

The script requests the MySQL root password when using interactive authentication.

## 8. Verify Database Backup

Check generated backup files:

```bash
sudo ls -lh /var/backups/student-portal/
```

Check backup directory size:

```bash
sudo du -sh /var/backups/student-portal/
```

Validate compressed backup:

```bash
sudo gzip -t /var/backups/student-portal/student_portal_*.sql.gz
```

A successful validation produces no error output.

## 9. Backup Logging

The script records backup activities in:

```text
/var/log/student-portal/backup.log
```

View backup logs
