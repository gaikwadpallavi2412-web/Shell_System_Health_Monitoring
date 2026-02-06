# 🖥️ Linux System Health Monitoring Script

## 📌 Project Description
This project is a Linux System Health Monitoring tool built using Bash Shell Scripting.

The script monitors key system resources such as Disk Usage, Memory Usage, CPU Load, and Service Status.  
It logs warnings and system status messages into a log file for monitoring and troubleshooting.

---

## 🚀 Features
- Monitors Disk Usage (Multiple Drives)
- Monitors Memory Utilization
- Monitors CPU Load Average
- Checks Critical Service Status
- Logs alerts and status messages with timestamps
- Threshold-based monitoring
- Can be automated using cron jobs
- Lightweight and production-friendly

---

## 🛠 Technologies Used
- Bash Shell Scripting
- Linux System Commands
- df (Disk Usage)
- free (Memory Usage)
- uptime (CPU Load)
- systemctl (Service Monitoring)
- awk / sed (Data Processing)
- Logger / Log File Monitoring

---

## 📂 Project Structure
```
system_health_monitor.sh
logs/
system_health_monitor_log.log
README.md
```

---

## ▶️ How to Run

### Step 1: Give execute permission
```bash
chmod +x system_health_monitor.sh
```

### Step 2: Run the script
```bash
./system_health_monitor.sh
```

---

## ⚙️ Configuration

### Threshold Values
Inside script:
```bash
disk_threshold=80
memory_threshold=75
cpu_threshold=75
```

You can modify these values based on server requirements.

---

### Log File Location
```bash
log_file=/path/to/log/system_health_monitor_log.log
```

Ensure log directory exists and has write permissions.

---

## 📊 Monitoring Details

### Disk Monitoring
- Checks disk utilization for configured drives
- Triggers alert if usage exceeds threshold

---

### Memory Monitoring
- Calculates memory usage percentage
- Triggers alert if usage exceeds threshold

---

### CPU Monitoring
- Checks CPU load average
- Triggers alert if load exceeds threshold

---

### Service Monitoring
- Checks service status using systemctl
- Default service monitored: ssh
- Can be changed inside script

---

## 📋 Sample Log Output
```
[Fri Feb 06 10:00:01 IST 2026] : DISK OK : C:\ : 65%
[Fri Feb 06 10:00:01 IST 2026] : MEMORY OK : 60%
[Fri Feb 06 10:00:01 IST 2026] : CPU SPACE OK : 30%
[Fri Feb 06 10:00:01 IST 2026] : SERVICE OK : ssh is OK
```

---

## ⏰ Cron Automation

Run script every 5 minutes:

```bash
*/5 * * * * /path/system_health_monitor.sh >> monitor.log
```

---

## ⚠️ Notes
- Requires systemctl (SystemD based systems)
- Ensure script has execute permissions
- Ensure log directory exists
- Test script manually before scheduling cron job
- Requires appropriate user privileges for service checks

---

## 📈 Future Enhancements
- Add Email Alert Notifications
- Add Slack / Teams Integration
- Add Disk I/O Monitoring
- Add Multi-Service Monitoring
- Add HTML Monitoring Dashboard
- Add Config File Support

---

## 👨‍💻 Author
Pallavi

---

## ⭐ If you like this project
Give it a ⭐ on GitHub
