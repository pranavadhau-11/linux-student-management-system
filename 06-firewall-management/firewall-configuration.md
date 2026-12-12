# Firewall Configuration – Student Management System

## 1. Overview

This module explains how to configure and manage the Linux firewall using `firewalld` on RHEL 9.

The firewall controls incoming and outgoing network traffic. In this project, HTTP traffic is allowed so users can access the Student Management System through the Apache web server.

## 2. Problem Statement

A Linux firewall may block incoming HTTP connections by default.

Even when Apache is installed and running, users may not be able to access the application from another machine if HTTP traffic is blocked.

Common problems include:
- Website not accessible from another machine.
- HTTP connections blocked by firewall rules.
- Apache running but browser unable to connect.
- Incorrect firewall configuration.

## 3. Solution

Configure `firewalld` to allow HTTP traffic on port 80.

The project uses:
- Apache HTTP Server – Port 80
- Flask/Gunicorn – Port 8000 (localhost only)
- MySQL – Port 3306 (localhost only)

**Security note:** Only HTTP access is opened for this project. Gunicorn and MySQL should remain restricted to localhost and should not be exposed publicly.

## 4. Check Firewall Status

Check whether firewalld is installed:

```bash
rpm -q firewalld
```

Check firewall service status:

```bash
sudo systemctl status firewalld
```

Check whether the firewall is running:

```bash
sudo firewall-cmd --state
```

Expected output:

```text
running
```

## 5. Start and Enable Firewall

Start the firewall:

```bash
sudo systemctl start firewalld
```

Enable automatic startup during boot:

```bash
sudo systemctl enable firewalld
```

Start and enable together:

```bash
sudo systemctl enable --now firewalld
```

## 6. Check Active Firewall Zone

Display the active firewall zone:

```bash
sudo firewall-cmd --get-active-zones
```

Display the default zone:

```bash
sudo firewall-cmd --get-default-zone
```

Display the current firewall rules:

```bash
sudo firewall-cmd --list-all
```

## 7. Allow HTTP Traffic

Allow HTTP traffic permanently:

```bash
sudo firewall-cmd --permanent --add-service=http
```

This allows incoming HTTP connections through the default HTTP service port, TCP 80.

Reload firewall rules:

```bash
sudo firewall-cmd --reload
```

Verify the HTTP service:

```bash
sudo firewall-cmd --list-services
```

Expected output should include:

```text
http
```

## 8. Verify Port 80

Check whether HTTP is allowed:

```bash
sudo firewall-cmd --query-service=http
```

Expected output:

```text
yes
```

Check the firewall port configuration:

```bash
sudo firewall-cmd --list-ports
```

Note: HTTP is configured as a service, so port 80 may not appear in the manually added port list. Check `--list-services` as well.

## 9. Test Apache Web Server

Check Apache status:

```bash
sudo systemctl status httpd
```

Test the website locally:

```bash
curl http://localhost
```

Test the application health endpoint:

```bash
curl http://localhost/health
```

If Apache reverse proxy is configured correctly, the health endpoint should reach the Flask application through Gunicorn.

## 10. Remove HTTP Rule (If Required)

Remove the permanent HTTP service rule:

```bash
sudo firewall-cmd --permanent --remove-service=http
```

Reload firewall rules:

```bash
sudo firewall-cmd --reload
```

Verify:

```bash
sudo firewall-cmd --query-service=http
```

## 11. Common Firewall Commands

| Command | Purpose |
|---|---|
| `sudo systemctl start firewalld` | Start firewall |
| `sudo systemctl enable firewalld` | Enable firewall at boot |
| `sudo firewall-cmd --state` | Check firewall state |
| `sudo firewall-cmd --get-active-zones` | Display active zones |
| `sudo firewall-cmd --list-all` | Display firewall configuration |
| `sudo firewall-cmd --list-services` | List allowed services |
| `sudo firewall-cmd --permanent --add-service=http` | Allow HTTP permanently |
| `sudo firewall-cmd --reload` | Reload firewall rules |
| `sudo firewall-cmd --query-service=http` | Verify HTTP permission |
| `sudo firewall-cmd --permanent --remove-service=http` | Remove HTTP rule |

## 12. Troubleshooting

### Problem 1: Firewall Is Not Running

Check:

```bash
sudo firewall-cmd --state
```

Solution:

```bash
sudo systemctl enable --now firewalld
```

### Problem 2: Website
