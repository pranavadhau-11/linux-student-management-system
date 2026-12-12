# 01. Linux Server Installation and Setup

## 1. Overview

This module covers the initial setup of the RHEL 9 Linux server required for the Student Management System project.

The Linux server provides the environment for hosting the Python Flask application, Apache web server and MySQL database.

## 2. Environment Requirements

| Component | Requirement |
|---|---|
| Operating System | RHEL 9 |
| Access | Root / Sudo privileges |
| Virtualization | Oracle VirtualBox |
| Package Manager | DNF |
| Web Server | Apache HTTP Server |
| Python | Python 3 |
| Firewall | firewalld |

## 3. Verify Linux Operating System

First, verify the installed Linux distribution.

```bash
cat /etc/redhat-release
```

Display system information:

```bash
hostnamectl
```

Check memory:

```bash
free -h
```

Check disk space:

```bash
df -h
```

## 4. Update Linux System

Update the installed packages and system repositories.

```bash
sudo dnf update -y
```

**Purpose:**
- Update installed packages.
- Apply available system updates.
- Maintain a stable server environment.

## 5. Install Required Packages

Install the packages required for the project.

```bash
sudo dnf install -y httpd python3 python3-pip python3-devel gcc \
mysql-devel policycoreutils-python-utils firewalld wget
```

### Package Description

| Package | Purpose |
|---|---|
| httpd | Apache web server |
| python3 | Python programming environment |
| python3-pip | Python package manager |
| python3-devel | Python development headers |
| gcc | C compiler |
| mysql-devel | MySQL development libraries |
| policycoreutils-python-utils | SELinux administration utilities |
| firewalld | Firewall management |
| wget | Download files from the internet |

## 6. Start and Enable Services

Start Apache and Firewall services and configure them to start automatically during system boot.

```bash
sudo systemctl enable --now httpd
sudo systemctl enable --now firewalld
```

### Verify Apache Service

```bash
sudo systemctl status httpd --no-pager
```

### Verify Firewall Service

```bash
sudo systemctl status firewalld --no-pager
```

## 7. Verify Package Installation

Check Apache version:

```bash
httpd -v
```

Check Python version:

```bash
python3 --version
```

Check pip version:

```bash
pip3 --version
```

Check installed packages:

```bash
rpm -q httpd python3 python3-pip python3-devel gcc mysql-devel firewal
