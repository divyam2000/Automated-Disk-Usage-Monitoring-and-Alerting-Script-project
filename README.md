#Project Title
Automated Disk Usage Monitoring and Alerting Script
# Project Description

The Automated Disk Usage Monitoring and Alerting Script is a Bash-based automation tool that helps Linux administrators continuously monitor disk partition usage.

It automatically checks all mounted partitions and generates alerts when disk usage exceeds a set threshold (default 80%).
The script supports logging, optional email alerts, and cron scheduling for periodic monitoring — making it ideal for Linux system administration, DevOps, and server management tasks.

# Features
# 1. Partition Scanning

Lists all mounted disk partitions using df -h.

Displays partition name, size, used space, and usage percentage.

# 2. Threshold Alerting

Compares each partition’s usage with a configurable threshold (default: 80%).

Generates alerts if usage exceeds the limit.

# 3. Logging

Records all events to a log file:

/var/log/disk_monitor.log


Includes timestamps, usage details, and alert messages.

# 4. Email Notification (Optional)

Sends alert emails using mail or sendmail when disk usage exceeds the limit.

Great for remote or production servers.

# 5. Cron Integration

Can be automated to run periodically using cron jobs.

Example: check every hour

0 * * * * /path/to/disk_monitor.sh

💬 6. Self-Documentation

Clean, readable code with inline comments.

README file explaining setup, configuration, and examples.

# Skills Demonstrated

✅ Linux system administration
✅ Bash scripting and command-line utilities
✅ Disk and filesystem monitoring
✅ System logging and alerting
✅ Automation using cron jobs
✅ Troubleshooting

# Prerequisites

Before running the script, make sure:

You are using a Linux system (Ubuntu, CentOS, Fedora, etc.)

You have sudo privileges to write logs in /var/log/

You have mail or sendmail installed (for email alerts)

Install mailutils if not already present:

sudo apt install mailutils

# Configuration

Open the script (disk_monitor.sh) and adjust these variables if needed:

THRESHOLD=80                        # Alert threshold percentage
EMAIL="admin@example.com"            # Email address for alerts (leave blank "" to disable)
LOG_FILE="/var/log/disk_monitor.log" # Path to log file

# Installation & Setup
1️⃣ Clone the Repository
git clone https://github.com/yourusername/linux-disk-monitor.git
cd linux-disk-monitor

2️⃣ Make the Script Executable
chmod +x disk_monitor.sh

3️⃣ Run the Script
sudo ./disk_monitor.sh

4️⃣ View Log File
sudo cat /var/log/disk_monitor.log

5️⃣ Schedule Periodic Checks (Cron)

To run every hour:

sudo crontab -e


Add the line:

0 * * * * /path/to/disk_monitor.sh

# Example Output
# Normal Usage
[2025-10-26 14:05:12] INFO: /dev/sda1 (/boot) usage at 52% is within safe limit.

# High Usage Alert
[2025-10-26 14:05:12] WARNING: /dev/sdb1 (/data) usage at 91% exceeds threshold (80%).
[2025-10-26 14:05:12] INFO: Email alert sent to admin@example.com for /dev/sdb1 usage at 91%.

# Author
M Divya