#!/bin/bash
set -e

set -- "${1:-/var/log/app}" "${2:-www-data}"
set -- "${1%/}" "$2"

mkdir -p $1
chown root:$2 $1
chmod 2750 $1

cat << EOF > /etc/logrotate.d/app
$1/*.log {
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
