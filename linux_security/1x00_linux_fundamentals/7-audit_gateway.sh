#!/bin/bash
set -e

AUDITOR="${1:-auditor}"
WRAPPER="/usr/local/bin/audit-read-secret"
SECRET="/var/www/html/secret_config.php"
SUDOERS_FILE="/etc/sudoers.d/audit-read-secret"

cat << 'EOF' > "$WRAPPER"
#!/bin/sh
exec /bin/cat /var/www/html/secret_config.php
EOF

chown root:root "$WRAPPER"
chmod 0755 "$WRAPPER"

cat << EOF > "$SUDOERS_FILE"
$AUDITOR ALL=(root) NOPASSWD: $WRAPPER ""
EOF

chmod 0440 "$SUDOERS_FILE"
visudo -cf "$SUDOERS_FILE" >/dev/null
