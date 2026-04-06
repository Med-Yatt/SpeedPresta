#!/bin/bash

DATE=$(date +%d%m%Y_%H%M)
REP1="/var/www/html"
REP2="/etc/nginx"
DEST="/save/files/"
LOG="/save/logs/files.log"

rsync -av  $REP1/wordpress/*.conf $DEST
rsync -av  $REP1/wordpress/index* $DEST
rsync -av  $REP1/wordpress/wp-config.php $DEST
rsync -av  $REP2/*.conf $DEST
rsync -av  $REP2/conf.d/* $DEST
[[ $? == 0 ]] && {
	echo "$DATE - Sauvegarde fichiers : OK" >> "$LOG" 2>&1
} || echo "$DATE - Sauvegarde fichiers : KO" >> "$LOG" 2>&1

