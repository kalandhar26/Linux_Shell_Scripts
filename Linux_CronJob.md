# ⏰ Cron Job — Task Scheduling in Linux

## 🧩 What is a Cron Job?

**Cron** allows users to schedule tasks or commands to run automatically at specified intervals.  
A **Cron Job** is an entry in the cron scheduler that defines when and what to execute.

---

## 💡 Why Use Cron Jobs?

Cron jobs automate repetitive or time-based tasks without manual intervention.

**Examples:**

- Backing up files daily.
- Running system maintenance scripts.
- Sending automatic email reports.
- Cleaning up old logs.
- Running website or database backup scripts weekly.

---

## ⚙️ How Cron Works

- Cron runs as a **daemon** (background process) called `crond`.
- Cron reads job schedules from configuration files known as **crontabs** (short for “cron tables”).
- Each user (including root) can have their own crontab file.

**Service Name:** `crond`

You can check its status using:

```bash
systemctl status crond.service
# or (on Ubuntu/Debian)
systemctl status cron
```

---

## 📋 Managing Crontab Entries

| Command                   | Description                                            |
|---------------------------|--------------------------------------------------------|
| `crontab -e`              | Edit your cron jobs                                    |
| `crontab -l`              | List current cron jobs                                 |
| `crontab -r`              | Remove all cron jobs (**Warning:** deletes everything) |
| `crontab -u username -e`  | Edit another user’s crontab (requires sudo/root)       |
| `sudo crontab -u root -l` | List root user’s cron jobs                             |

---

## 🧮 Cron Job Format

Each cron job entry follows this format:

```
* * * * * command_to_run
```

This consists of **6 fields**:

| Field | Description  | Valid Values                 |
|-------|--------------|------------------------------|
| 1     | Minute       | 0–59                         |
| 2     | Hour         | 0–23                         |
| 3     | Day of Month | 1–31                         |
| 4     | Month        | 1–12                         |
| 5     | Day of Week  | 0–7 (0 and 7 = Sunday)       |
| 6     | Command      | The command or script to run |

---

### 🧠 Examples

| Cron Expression | Description                       | Example Command                    |
|-----------------|-----------------------------------|------------------------------------|
| `* * * * *`     | Every minute                      | `echo "Hello world"`               |
| `0 * * * *`     | Every hour                        | `echo "Hourly job"`                |
| `0 0 * * *`     | Every day at midnight             | `/usr/local/bin/daily_cleanup.sh`  |
| `0 3 * * 6`     | Every Saturday at 3 AM            | `/usr/local/bin/website_backup.sh` |
| `30 2 1 * *`    | 2:30 AM on the 1st of every month | `/usr/local/bin/monthly_report.sh` |
| `*/10 * * * *`  | Every 10 minutes                  | `echo "Running every 10 mins"`     |

---

### 🕓 Special Keywords

Instead of using numeric expressions, you can use shortcuts:

| Keyword    | Equivalent                 | Meaning                                  |
|------------|----------------------------|------------------------------------------|
| `@reboot`  | Run once at system startup | `@reboot /usr/local/bin/startup_task.sh` |
| `@hourly`  | `0 * * * *`                | Once every hour                          |
| `@daily`   | `0 0 * * *`                | Once every day                           |
| `@weekly`  | `0 0 * * 0`                | Once every week                          |
| `@monthly` | `0 0 1 * *`                | Once every month                         |
| `@yearly`  | `0 0 1 1 *`                | Once every year                          |

**Example:**

```bash
@reboot echo "Server restarted successfully" >> /var/log/cron.log
@hourly /usr/local/bin/clear_temp_files.sh
```

---

## 👤 Running Cron Jobs as a Specific User

It’s **not recommended** to run cron jobs as your normal user for application-level tasks.  
Use a **dedicated service account** (e.g., `www-data`, `mysql`, `backup`).

### Example:

To schedule a job for a web server user (`www-data`):

```bash
sudo crontab -u www-data -e
0 3 * * * /usr/local/bin/website_backup.sh
```

You must be **root** or have **sudo privileges** to edit another user’s crontab.

---

## 🧾 Logging and Monitoring Cron Jobs

Cron logs its activities to the system log file:

```bash
cat /var/log/syslog | grep CRON
# or
grep CRON /var/log/cron
```

To add logging for specific jobs:

```bash
* * * * * echo "Hello world" >> /home/user/cron_log.txt 2>&1
```

---

## 🧰 Useful Examples

### 1️⃣ Install a Package Every Minute (for demo)

```bash
* * * * * apt install -y tmux
```

### 2️⃣ Append Date to a File

```bash
* * * * * date >> /root/date.txt
```

### 3️⃣ Run a Python Script Every Saturday at 3 AM

```bash
0 3 * * 6 /usr/bin/python3 /var/www/html/scripts/weekly_report.py
```

### 4️⃣ Run Backup Script for Web Server

```bash
sudo crontab -u www-data -e
0 3 * * * /usr/local/bin/website_backup.sh
```

---

## 🧹 Remove or View Cron Jobs

| Action                 | Command                            |
|------------------------|------------------------------------|
| View current cron jobs | `crontab -l`                       |
| Delete all cron jobs   | `crontab -r`                       |
| Edit cron jobs         | `crontab -e`                       |
| Exit editor            | Press `Ctrl + D` or save and close |

---

## 🧠 Tips & Best Practices

- Always test your command before scheduling it.
- Use **absolute paths** for commands and files (e.g., `/usr/bin/python3` not `python3`).
- Redirect output and errors to a log file to troubleshoot.
- Avoid running frequent cron jobs (like every second/minute) on production servers.
- Keep scripts lightweight and secure.
- Use `sudo crontab -u <user> -e` to manage jobs per service.

---

## ✅ Summary

| Task                 | Command                        |
|----------------------|--------------------------------|
| Edit cron jobs       | `crontab -e`                   |
| View cron jobs       | `crontab -l`                   |
| Delete all cron jobs | `crontab -r`                   |
| Check cron service   | `systemctl status cron`        |
| View logs            | `cat /var/log/syslog           | grep CRON` |
| Run job every minute | `* * * * * command`            |
| Run weekly job       | `0 3 * * 6 /path/to/script.sh` |
| Run at reboot        | `@reboot command`              |

---

## 🧑‍💻 Example Scenario: Website Backup Every Saturday

A website needs a backup job that runs every Saturday at 3 AM.

**Step 1:** Edit crontab for web server user

```bash
sudo crontab -u www-data -e
```

**Step 2:** Add the job

```bash
0 3 * * 6 /usr/local/bin/website_backup.sh
```

**Step 3:** Save and exit.

---

## 💤 Logging Out from Terminal

Press:

```
Ctrl + D
```

or type:

```
exit
```

---

📘 **Cron Jobs = Automation + Reliability**
> Schedule it once, and let Linux take care of the rest 🚀
