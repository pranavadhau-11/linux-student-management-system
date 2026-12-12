
#!/bin/bash

# =====================================================
# Project   : Linux Student Management System
# Module    : 08 - Database Backup Automation
# OS        : RHEL 9
# Database  : MySQL
# Purpose   : Automated MySQL Database Backup
# =====================================================

# Database Configuration
DB_NAME="student_portal"
DB_USER="root"

# Backup Configuration
BACKUP_DIR="/var/backups/student-portal"
LOG_DIR="/var/log/student-portal"
LOG_FILE="$LOG_DIR/backup.log"

# Timestamp
DATE=$(date +"%Y-%m-%d_%H-%M-%S")

# Backup File
BACKUP_FILE="$BACKUP_DIR/${DB_NAME}_${DATE}.sql.gz"

# =====================================================
# FUNCTION: Logging
# =====================================================

log_message() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

# =====================================================
# FUNCTION: Check Root Permission
# =====================================================

if [[ $EUID -ne 0 ]]; then
    echo "ERROR: Please run this script using sudo."
    exit 1
fi

# =====================================================
# FUNCTION: Create Backup Directories
# =====================================================

mkdir -p "$BACKUP_DIR" "$LOG_DIR"

chmod 700 "$BACKUP_DIR"
chmod 750 "$LOG_DIR"

log_message "Database backup process started."

# =====================================================
# FUNCTION: Check MySQL Service
# =====================================================

if ! systemctl is-active --quiet mysqld; then
    log_message "ERROR: MySQL service is not running."
    exit 1
fi

log_message "MySQL service is running."

# =====================================================
# FUNCTION: Check Required Commands
# =====================================================

for CMD in mysqldump gzip; do
    if ! command -v "$CMD" >/dev/null 2>&1; then
        log_message "ERROR: Required command $CMD not found."
        exit 1
    fi
done

# =====================================================
# FUNCTION: Database Backup
# =====================================================

log_message "Starting backup of database: $DB_NAME"

if mysqldump --user="$DB_USER" -p "$DB_NAME" | gzip > "$BACKUP_FILE"; then

    if [[ -s "$BACKUP_FILE" ]] && gzip -t "$BACKUP_FILE"; then
        chmod 600 "$BACKUP_FILE"

        log_message "SUCCESS: Database backup completed."
        log_message "Backup file: $BACKUP_FILE"

    else
        rm -f "$BACKUP_FILE"
        log_message "ERROR: Backup file validation failed."
        exit 1
    fi

else
    rm -f "$BACKUP_FILE"
    log_message "ERROR: Database backup failed."
    exit 1
fi

# =====================================================
# FUNCTION: Backup Size
# =====================================================

BACKUP_SIZE=$(du -h "$BACKUP_FILE" | awk '{print $1}')

log_message "Backup size: $BACKUP_SIZE"

# =====================================================
# FUNCTION: Remove Old Backups
# Keep backups for 7 days
# =====================================================

find "$BACKUP_DIR" \
    -type f \
    -name "${DB_NAME}_*.sql.gz" \
    -mtime +7 \
    -delete

log_message "Old backups cleanup completed."

# =====================================================
# FUNCTION: Final Status
# =====================================================

log_message "Database backup process completed successfully."

echo "--------------------------------------"
echo "DATABASE BACKUP COMPLETED"
echo "--------------------------------------"
echo "Database    : $DB_NAME"
echo "Backup File : $BACKUP_FILE"
echo "Backup Size : $BACKUP_SIZE"
echo "Backup Path : $BACKUP_DIR"
echo "--------------------------------------"

