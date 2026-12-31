#!/bin/bash
set -e

set -- "${1:-/var/log/app}" "${2:-www-data}"
LOG_DIR="${1%/}"

mkdir -p "$LOG_DIR"
chown root:$2 "$LOG_DIR"
chmod 2750 "$LOG_DIR"

cat << EOF > /etc/logrotate.d/app
$LOG_DIR/*.log {
    daily
    rotate 7
    missingok
    notifempty
    compress
    delaycompress
    create 0640 root $2
}
EOF

chmod 0644 /etc/logrotate.d/app
