#!/bin/bash

DATE=$(date +%d%m%Y_%H%M)
DB_NAME="wordpress"
DB_USER="root"
DB_PWD="Passer123"

BACKUP_DIR="/save/database"
LOG="/save/logs"

sudo mysqldump -u"$DB_USER" -p"$DB_PWD" "$DB_NAME"  | gzip > "$BACKUP_DIR/${DB_NAME}_$DATE.sql.gz"
[[ $? == 0 ]] && {
	echo "$DATE - Sauvegarde $DB_NAME DB OK" >> "$LOG/${DB_NAME}.log" 2>&1
} || echo "Erreur lors de la Sauvegarde"
	
