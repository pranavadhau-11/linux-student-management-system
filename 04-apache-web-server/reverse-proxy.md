# Apache Reverse Proxy Configuration

## 1. Overview

A Reverse Proxy is a server configuration in which Apache receives HTTP requests from clients and forwards those requests to an internal application server.

In this project, Apache HTTP Server works as a Reverse Proxy and forwards incoming browser requests to the Python Flask application running through Gunicorn on port `8000`.

The Flask application is not directly exposed to external users.

## 2. Project Architecture

```text
              Client / Browser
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
             ProxyPass Directive
                     |
                     v
              Gunicorn Server
                Port 8000
                     |
                     v
              Python Flask
               Application
                     |
                     v
                MySQL 8.4
               Port 3306
                     |
                     v
              Student Records
```

## 3. Problem Statement

The Flask application runs internally on port 8000.

Allowing users to access the Flask development server directly is not a suitable deployment architecture.

Problems include:

- Application server exposure.
- No centralized web server entry point.
- Difficult web server configuration management.
- No Apache-level access and error logging.

## 4. Solution

Configure Apache HTTP Server as a Reverse Proxy.

Apache listens on HTTP port 80 and forwards incoming requests to Gunicorn running on `127.0.0.1:8000`.

This provides a centralized entry point for the Student Management System.

## 5. Technologies Used

| Technology | Purpose |
|---|---|
| Apache HTTP Server | Web server |
| mod_proxy | Proxy functionality |
| mod_proxy_http | HTTP proxy support |
| Gunicorn | Python application server |
| Flask | Application framework |
| RHEL 9 | Operating system |

## 6. Check Apache Proxy Modules

Check whether the required proxy modules are loaded:

```bash
sudo httpd -M | grep proxy
```

Expected modules:

```text
proxy_module (shared)
proxy_http_module (shared)
```

These modules allow Apache to forward HTTP requests to the Flask application.

## 7. Create Apache Virtual Host Configuration

Create the configuration file:

```bash
sudo nano /etc/httpd/conf.d/student-portal.conf
```

Add the following configuration:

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

Save the file.

## 8. Understand Apache Proxy Directives

| Directive | Purpose |
|---|---|
| VirtualHost *:80 | Accepts HTTP requests on port 80 |
| ServerName | Defines the virtual host name |
| ProxyPreserveHost On | Preserves the original Host header |
| ProxyPass | Forwards requests to Gunicorn |
| ProxyPassReverse | Handles relevant response redirect headers |
| ErrorLog | Stores Apache error logs |
| CustomLog | Stores Apache access logs |

## 9. Configure SELinux

SELinux may prevent Apache from connecting to the internal Flask application.

Allow Apache to make network connections:

```bash
sudo setsebool -P httpd_can_network_connect 1
```

Verify the Boolean:

```bash
getsebool httpd_can_network_connect
```

Expected output:

```text
httpd_can_network_connect --> on
```

## 10. Test Apache Configuration

Check the Apache configuration syntax:

```bash
sudo apachectl configtest
```

Expected output:

```text
Syntax OK
```

If syntax is correct, restart Apache:

```bash
sudo systemctl restart httpd
```

Check Apache status:

```bash
sudo systemctl status httpd
```

## 11. Configure Firewall

Allow HTTP traffic through firewalld:

```bash
sudo firewall-cmd --permanent --add-service=http
```

Reload firewall rules:

```bash
sudo firewall-cmd --reload
```

Verify:

```bash
sudo firewall-cmd --list-services
```


