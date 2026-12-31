#!/bin/bash
set -e

LOG_DIR="${1:-/var/log/app}"
GROUP="${2:-www-data}"
LOG_DIR="${LOG_DIR%/}"

mkdir -p "$LOG_DIR"
chgrp "$GROUP" "$LOG_DIR"
chmod 2750 "$LOG_DIR"

cat << EOF > /etc/logrotate.d/app
$LOG_DIR/*.log {
    daily
    rotate 7
    missingok
    notifempty
    compress
    delaycompress
    create 0640 root $GROUP
}
EOF

chmod 0644 /etc/logrotate.d/app
