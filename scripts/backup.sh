DATE=$(date +"%Y%m%d_%H%M")

BACKUP_FILE="$BACKUP_DIR/${APP_NAME}_$DATE.sql.gz"

DB_NAME=$(grep "^DB_DATABASE=" .env | cut -d '=' -f2-)
DB_USER=$(grep "^DB_USERNAME=" .env | cut -d '=' -f2-)
DB_PASS=$(grep "^DB_PASSWORD=" .env | cut -d '=' -f2-)

mkdir -p "$BACKUP_DIR"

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
    -name "${APP_NAME}_*.sql.gz" \
    -mtime +"$BACKUP_RETENTION_DAYS" \
    -delete

echo ""
echo "Latest backups:"
ls -lhtr "$BACKUP_DIR"/${APP_NAME}_*.sql.gz | tail -5

echo ""
success "Done."