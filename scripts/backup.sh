#!/bin/bash

set -e

#######################################
# Database Backup
#######################################

backup_database() {

cd "$ROOT_DIR" || exit 1

local DATE
local DB_NAME
local DB_USER
local DB_PASS
local BACKUP_FILE

DATE=$(date +"%Y%m%d_%H%M")

BACKUP_FILE="$BACKUP_DIR/medadrangi_$DATE.sql.gz"
DB_NAME=$(grep "^DB_DATABASE=" .env | cut -d '=' -f2-)
DB_USER=$(grep "^DB_USERNAME=" .env | cut -d '=' -f2-)
DB_PASS=$(grep "^DB_PASSWORD=" .env | cut -d '=' -f2-)

mkdir -p "$BACKUP_DIR"

BACKUP_FILE="$BACKUP_DIR/medadrangi_$DATE.sql.gz"

info "Creating database backup..."

mysqldump \
  --single-transaction \
  --quick \
  -u"$DB_USER" \
  -p"$DB_PASS" \
  "$DB_NAME" \
| gzip > "$BACKUP_FILE"

echo ""
echo "Backup created successfully:"
ls -lh "$BACKUP_FILE"

echo ""
echo "Removing backups older than 30 days..."
find "$BACKUP_DIR" \
    -name "medadrangi_*.sql.gz" \
    -mtime +"$BACKUP_RETENTION_DAYS" \
    -delete

echo ""
echo "Latest backups:"
ls -lhtr "$BACKUP_DIR"/medadrangi_*.sql.gz | tail -5

echo ""
success "Done."
}
