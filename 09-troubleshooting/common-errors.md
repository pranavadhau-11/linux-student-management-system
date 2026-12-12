# Student Management System – Troubleshooting

## 1. Apache Service Not Starting

**Check:**
```bash
sudo systemctl status httpd
```

**Check configuration:**
```bash
sudo apachectl configtest
```

## 2. Flask Application Not Running

**Check:**
```bash
sudo systemctl status student-portal
```

**View logs:**
```bash
sudo journalctl -u student-portal -n 50
```

## 3. MySQL Connection Error

**Check MySQL:**
```bash
sudo systemctl status mysqld
```

**Test database login:**
```bash
mysql -u studentapp -p student_portal
```

## 4. Apache Reverse Proxy Error

**Check proxy modules:**
```bash
sudo httpd -M | grep proxy
```

**Test Flask locally:**
```bash
curl http://127.0.0.1:8000/health
```

## 5. Firewall Issue

**Check allowed services:**
```bash
sudo firewall-cmd --list-services
```

## 6. SELinux Issue

**Check SELinux mode:**
```bash
getenforce
```

**Verify Apache network connection permission:**
```bash
getsebool httpd_can_network_connect
```
