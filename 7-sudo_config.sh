#!/bin/bash

if [ -z "$1" ]; then
    echo "Usage: $0 <username>" >&2
    exit 1
fi

TMP="$(mktemp)"
trap 'rm -f "$TMP"' EXIT

cat << EOF > "$TMP"
$1 ALL=(root) /usr/bin/systemctl restart apache2, /usr/bin/journalctl
EOF

chmod 0440 "$TMP"

if visudo -c -f "$TMP"; then
    cp "$TMP" /etc/sudoers.d/junior
    chown root:root /etc/sudoers.d/junior
    chmod 0440 /etc/sudoers.d/junior
else
    echo "Error: Invalid sudoers syntax. Changes were not applied." >&2
    exit 1
fi
