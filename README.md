# db-guardian

Automated MariaDB backup script with compression, timestamped files, 7-day retention, and logging. Built as part of my [syseng-journey](https://github.com/biroue10/syseng-journey) — a hands-on path from Service Desk to Junior Systems Administrator.

---

## What It Does

- Dumps all MariaDB databases automatically
- Compresses each backup (`.sql.gz`)
- Names files with date and time — no overwriting
- Deletes backups older than 7 days
- Logs every action with timestamp
- Runs nightly at 02:00 via cron

---

## Backup Output

```
/var/backups/db-guardian/
├── monsite_db_2026-06-14_02-21-56.sql.gz
├── mysql_2026-06-14_02-21-56.sql.gz
└── sys_2026-06-14_02-21-56.sql.gz
```

---

## Setup

**1. Clone the repo:**
```bash
git clone https://github.com/biroue10/db-guardian.git
cd db-guardian
chmod +x db-guardian.sh
```

**2. Edit the variables at the top of the script:**
```bash
BACKUP_DIR="/var/backups/db-guardian"
DB_USER="root"
DB_PASS="your_mariadb_password"
RETENTION_DAYS=7
```

**3. Create the backup directory:**
```bash
sudo mkdir -p /var/backups/db-guardian
```

**4. Run manually to test:**
```bash
sudo ./db-guardian.sh
```

**5. Schedule with cron (runs every night at 02:00):**
```bash
sudo crontab -e
```
```
0 2 * * * /path/to/db-guardian.sh
```

---

## Sample Log

```
[2026-06-14_02-21-56] ==============================
[2026-06-14_02-21-56] DB-Guardian backup started
[2026-06-14_02-21-56] ==============================
[2026-06-14_02-21-56] Starting database backup...
[2026-06-14_02-21-56] Backed up: monsite_db → /var/backups/db-guardian/monsite_db_2026-06-14_02-21-56.sql.gz
[2026-06-14_02-21-56] Backed up: mysql → /var/backups/db-guardian/mysql_2026-06-14_02-21-56.sql.gz
[2026-06-14_02-21-56] Removing backups older than 7 days...
[2026-06-14_02-21-56] Cleanup done.
[2026-06-14_02-21-56] Backup completed successfully
[2026-06-14_02-21-56] ==============================
```

---

## Requirements

```bash
sudo dnf install mariadb mariadb-server -y
```

---

## Roadmap

- [ ] Email alert on backup failure
- [ ] Remote backup copy (rsync to another server)
- [ ] Restore script — restore a specific database from a backup file
- [ ] Backup size report in the log

---

## Part of

[biroue10/syseng-journey](https://github.com/biroue10/syseng-journey) — documenting my path from Service Desk Analyst to Junior Systems Administrator.
