# Module 04: Apache Web Server Configuration

## 1. Overview

Apache HTTP Server is used as the frontend web server for the Linux Student Management System.

In this project, Apache receives HTTP requests from users and forwards them to the Python Flask application running through Gunicorn.

Apache listens on port 80, while Gunicorn runs internally on port 8000.

## 2. Technologies Used

| Technology | Purpose |
|---|---|
| RHEL 9 | Operating System |
| Apache HTTP Server | Web Server |
| Python Flask | Web Application |
| Gunicorn | Application Server |
| MySQL 8.4 | Database |
| firewalld | Firewall Management |
| SELinux | Security Management |

## 3. Problem Statement

A web application requires a web server to accept incoming browser requests and deliver application responses.

Without Apache:
- Users cannot access the application through the configured HTTP entry point.
- Web traffic cannot be managed through Apache.
- Application access and error logs are not centrally maintained.
- Reverse proxy configuration cannot be implemented.

## 4. Solution

Apache HTTP Server is installed and configured on RHEL 9.

The configuration includes:

- Apache installation.
- HTTP service management.
- VirtualHost configuration.
- Reverse proxy integration.
- Firewall configuration.
- SELinux permissions.
- Configuration validation.
- Website accessibility testing.

## 5. Install Apache HTTP Server

Update the Linux server:

```bash
sudo dnf update -y
```

Install Apache:

```bash
sudo dnf install -y httpd
```

Check Apache version:

```bash
httpd -v
```

## 6. Start and Enable Apache Service

Start Apache:

```bash
sudo systemctl start httpd
```

Enable automatic startup:

```bash
sudo systemctl enable httpd
```

Alternatively, perform both operations together:

```bash
sudo systemctl enable --now httpd
```

Check service status:

```bash
sudo systemctl status httpd
```

Expected result:

```text
Active: active (running)
```

## 7. Understand Apache Configuration Files

Important Apache directories and files:

| Path | Purpose |
|---|---|
| /etc/httpd/ | Apache configuration directory |
| /etc/httpd/conf/httpd.conf | Main Apache configuration |
| /etc/httpd/conf.d/ | Additional configuration files |
| /var/www/html/ | Default website document root |
| /var/log/httpd/ | Apache log directory |
| /usr/sbin/httpd | Apache server executable |

View the main configuration:

```bash
sudo nano /etc/httpd/conf/httpd.conf
```

List additional configuration files:

```bash
ls -l /etc/httpd/conf.d/
```

## 8. Configure VirtualHost

Create a separate Apache configuration for the Student Management System:

```bash
sudo nano /etc/httpd/conf.d/student-portal.conf
```

Add:

```apache
<VirtualHost *:80>

    ServerName localhost

    ProxyPreserveHost On

    ProxyPass / http://127.0.0.1:8000/
    ProxyPassReverse / http://127.0.0.1:8000/

    ErrorLog /var/log/httpd/student-portal-error.log

    CustomLog /var/log/httpd/student-portal-access.log combined

</VirtualHost>
```

Save the configuration.

## 9. Configure Apache Modules

Check the required proxy modules:

```bash
sudo httpd -M | grep proxy
```

Required modules:

- proxy_module
- proxy_http_module

These modules allow Apache to forward HTTP requests to Gunicorn.

## 10. Configure Firewall

Allow HTTP traffic:

```bash
sudo firewall-cmd --permanent --add-service=http
```

Reload firewall rules:

```bash
sudo firewall-cmd --reload
```

Verify firewall configuration:

```bash
sudo firewall-cmd --list-all
```

## 11. Configure SELinux

Allow Apache to connect to the Flask application running through Gunicorn:

```bash
sudo setsebool -P httpd_can_network_connect 1
```

Verify:

```bash
getsebool httpd_can_network_connect
```

Expected output:

```text
httpd_can_network_connect --> on
```

## 12. Validate Apache Configuration

Check configuration syntax:

```bash
sudo apachectl configtest
```

Expected output:

```text
Syntax OK
```

Restart Apache:

```bash
sudo systemctl restart httpd
```

Check service status:

```bash
sudo systemctl status httpd
```

## 13. Test Apache Web Server

Check HTTP response locally:

```bash
curl -I http://localhost
```

Test the application through Apache:

```bash
curl http://localhost/health
```

Expected application output:

```text
Application is running and MySQL connection is successful.
```

Find the server IP:

```bash
hostname -I
```

Open the website:

```text
http://SERVER-IP
```

Replace SERVER-IP with your actual RHEL VM IP address.

## 14. Apache Log Management

Apache maintains access and error logs.

View access logs:

```bash
sudo tail -f /var/log/httpd/student-portal-access.log
```

View error logs:

```bash
sudo tail -f /var/log/httpd/student-portal-error.log
```

View general Apache logs:

```bash
sudo journalctl -u httpd -n 50
```

## 15. Apache Service Management Commands

| Command | Purpose |
|---|---|
| systemctl start httpd | Start Apache |
| systemctl stop httpd | Stop Apache |
| systemctl restart httpd | Restart Apache |
| systemctl reload httpd | Reload Apache configuration |
| systemctl enable httpd | Enable startup at boot |
| systemctl status httpd | Check Apache status |
| apachectl configtest | Validate configuration |
| httpd -M | List loaded modules |

## 16. Troubleshooting

### Problem 1: Apache Service Failed

Check service status:

```bash
sudo systemctl status httpd
```

Check logs:

```bash
sudo journalctl -u httpd -xe
```

### Problem 2: Port 80 Already in Use

Check port usage:

```bash
sudo ss -tlnp | grep ':80'
```

Identify the process using the port before changing any service configuration.

### Problem 3: Website Not Accessible

Check Apache:

```bash
sudo systemctl status httpd
```

Check firewall:

```bash
sudo firewall-cmd --list-services
```

### Problem 4: 
