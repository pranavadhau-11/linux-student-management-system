# SELinux Configuration – Student Management System

## 1. Overview

SELinux (Security-Enhanced Linux) is a Linux security mechanism that provides additional access control.

In this project, SELinux is configured to allow Apache to communicate with the Flask application running through Gunicorn on localhost port 8000.

**Operating System:** RHEL 9

## 2. Problem Statement

Apache works as a reverse proxy and forwards browser requests to the Flask application.

However, SELinux security policies can prevent Apache from making network connections to the backend application.

This can cause problems such as:
- Apache displaying a 503 Service Unavailable error.
- Website not loading through the Apache reverse proxy.
- Apache being unable to connect to Gunicorn.
- Application working locally but failing through Apache.

## 3. Solution

Configure the SELinux boolean:

`httpd_can_network_connect`

This boolean allows the Apache HTTP service to make network connections.

The project uses the following command:

```bash
sudo setsebool -P httpd_can_network_connect 1
```

The `-P` option makes the setting persistent across reboots.

## 4. Check SELinux Status

Check the current SELinux mode:

```bash
getenforce
```

Possible outputs:

- `Enforcing` – SELinux security policies are enforced.
- `Permissive` – Policy violations are logged, but not blocked.
- `Disabled` – SELinux is disabled.

Check detailed SELinux status:

```bash
sestatus
```

## 5. Check Apache SELinux Boolean

Check the current value:

```bash
getsebool httpd_can_network_connect
```

Possible output:

```text
httpd_can_network_connect --> off
```

If the value is `off`, Apache may be prevented from connecting to the backend application by this policy.

## 6. Configure SELinux Boolean

Enable Apache network connections:

```bash
sudo setsebool -P httpd_can_network_connect 1
```

Explanation:

| Option | Purpose |
|---|---|
| `setsebool` | Changes an SELinux boolean |
| `-P` | Makes the setting persistent |
| `httpd_can_network_connect` | Apache network connection permission |
| `1` | Enables the boolean |

## 7. Verify SELinux Configuration

Run:

```bash
getsebool httpd_can_network_connect
```

Expected output:

```text
httpd_can_network_connect --> on
```

This confirms that the boolean is enabled.

## 8. Restart Apache

Restart Apache after changing the configuration:

```bash
sudo systemctl restart httpd
```

Check Apache status:

```bash
sudo systemctl status httpd
```

## 9. Test the Application

First, test the Flask application directly through Gunicorn:

```bash
curl http://127.0.0.1:8000/health
```

Next, test through Apache:

```bash
curl http://localhost/health
```

The health endpoint should return:

```text
Application is running and MySQL connection is successful.
```

This verifies that the request can reach the application through Apache and that the application can communicate with MySQL.

## 10. Troubleshooting

### Problem 1: Website Displays 503 Service Unavailable

Check the SELinux boolean:

```bash
getsebool httpd_can_network_connect
```

If it is disabled, enable it:

```bash
sudo setsebool -P httpd_can_network_connect 1
```

Restart Apache:

```bash
sudo systemctl restart httpd
```

### Problem 2: SELinux Command Not Found

Install the required SELinux administration package:

```bash
sudo dnf install -y policycoreutils-python-utils
```

### Problem 3: Apache Is Not Running

Check service status:

```bash
sudo systemctl status httpd
```

Check Apache error logs:

```bash
sudo tail -n 50 /var/log/httpd/student-portal-error.log
```

### Problem 4: Application Is Not Responding

Check the Flask/Gunicorn service:

```bash
sudo systemctl status student-portal
```

View application logs:

```bash
sudo journalctl -u student-portal -n 50
```

Test the backend directly:

```bash
curl http://127.0.0.1:8000/health
```

## 11. Important SELinux Commands

| Command | Purpose |
|---|---|
| `getenforce` | Check SELinux mode |
| `sestatus` | Display SELinux status |
| `getsebool httpd_can_network_connect` | Check Apache network boolean |
| `getsebool -a` | Display SELinux booleans |
| `sudo setsebool -P httpd_can_network_connect 1` | Enable the boolean permanently |
| `sudo systemctl restart httpd` | Restart Apache |

## 12. Security Best Practices

- Keep SELinux enabled in Enforcing mode where possible.
- Change only the SELinux permissions required by the application.
- Avoid disabling SELinux to fix application problems.
- Verify SELinux settings after configuration.
- Do not change unrelated security policies without a requirement.

## 13. Project Outcome

Successfully configured the SELinux boolean `httpd_can_network_connect` to allow Apache to connect to the Flask/Gunicorn backend.

This helps the Apache reverse proxy communicate with the application while keeping SELinux security enforcement enabled.

## 14. Screenshots to Upload

Save your actual terminal screenshots in the `10-screenshots/` directory:

1. `selinux-status.png` – Output of `getenforce` and `sestatus`.
2. `selinux-boolean-before.png` – Boolean before configuration.
3. `selinux-configuration.png` – `setsebool` command.
4. `selinux-boolean-after.png` – Boolean showing `on`.
5. `selinux-apache-test.png` – Successful Apache health check.

---

**Module:** 08 – SELinux Configuration  
**Operating System:** RHEL 9  
**Security Tool:** SELinux  
**Web Server:** Apache HTTP Server  
**SELinux Boolean:** httpd_can_network_connect
