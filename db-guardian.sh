#!/bin/bash
BACKUP_DIR="/var/backups/db-guardian"
DB_USER="root"
DB_PASS="biroue"
RETENTION_DAYS=7
DATE=$(date '+%Y-%m-%d_%H-%M-%S')
LOG_FILE="/var/log/db-guardian.log"


log() {
    echo "[$DATE] $1" | tee -a "$LOG_FILE"
}


backup_databases() {
    log "Starting database backup..."

    DATABASES=$(mysql -u "$DB_USER" -p"$DB_PASS" -e "SHOW DATABASES;" 2>/dev/null | grep -Ev "Database|information_schema|performance_schema")

    for DB in $DATABASES; do
        FILENAME="${BACKUP_DIR}/${DB}_${DATE}.sql.gz"
        mysqldump -u "$DB_USER" -p"$DB_PASS" "$DB" 2>/dev/null | gzip > "$FILENAME"
        log "Backed up: $DB → $FILENAME"
    done
}


cleanup_old_backups() {
    log "Removing backups older than $RETENTION_DAYS days..."
    find "$BACKUP_DIR" -name "*.sql.gz" -mtime +$RETENTION_DAYS -delete
    log "Cleanup done."
}


main() {
    log "=============================="
    log "DB-Guardian backup started"
    log "=============================="
    backup_databases
    cleanup_old_backups
    log "=============================="
    log "Backup completed successfully"
    log "=============================="
}

main
