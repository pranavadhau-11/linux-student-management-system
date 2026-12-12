# Systemd Service Configuration – Student Management System

## 1. Overview

This module explains how to configure a systemd service to run the Student Management System Flask application automatically in the background.

Instead of manually starting the Flask application every time, systemd manages the application service.

## 2. Problem Statement

When a Flask application is started manually, it may stop running when the terminal is closed or the server is restarted.

This creates problems such as:
- Application requires manual startup.
- Service is not automatically started after reboot.
- Application status is difficult to manage.
- Manual monitoring and restarting are required.

## 3. Solution

Configure a systemd service to manage the Flask application using Gunicorn.

The service provides:
- Automatic application startup.
- Background execution.
- Automatic restart on failure.
- Centralized service management.
- Application status monitoring.

## 4. Application Architecture

Browser → Apache → Gunicorn → Flask Application → MySQL Database

Gunicorn runs on `127.0.0.1:8000`, while Apache forwards incoming HTTP requests to the application.

## 5. Prerequisites

Before configuring systemd, ensure that:

- Apache is installed and configured.
- Python Flask application is available.
- Gunicorn is installed in the Python virtual environment.
- MySQL database is configured.
- Linux user `studentapp` exists.
- Application directory is `/opt/student-portal/app`.
- Virtual environment is `/opt/student-portal/venv`.
- Environment file is `/etc/student-portal.env`.

## 6. Create the Systemd Service File

Create the service configuration:

```bash
sudo nano /etc/systemd/system/student-portal.service
```

Add the following configuration:

```ini
[Unit]
Description=Student Management System Flask Application
After=network.target mysqld.service

[Service]
User=studentapp
Group=studentapp

WorkingDirectory=/opt/student-portal/app

EnvironmentFile=/etc/student-portal.env

ExecStart=/opt/student-portal/venv/bin/gunicorn \
    --workers 3 \
    --bind 127.0.0.1:8000 \
    app:app

Restart=always
RestartSec=5

[Install]
WantedBy=multi-user.target
```

## 7. Configuration Explanation

| Parameter | Purpose |
|---|---|
| Description | Defines the service name |
| After | Starts after network and MySQL services |
| User | Runs application as studentapp |
| Group | Sets the application group |
| WorkingDirectory | Defines application directory |
| EnvironmentFile | Loads database environment variables |
| ExecStart | Starts Flask through Gunicorn |
| --workers 3 | Runs three Gunicorn workers |
| --bind | Listens on localhost port 8000 |
| Restart=always | Restarts the service when it exits |
| RestartSec=5 | Waits five seconds before restarting |
| WantedBy | Enables startup in multi-user
