#!/bin/bash

if [ -z "$1" ] || [ -z "$2" ]; then
    echo "Usage: $0 <package> <pam-config-file>" >&2
    exit 1
fi

if ! dpkg -s $1 2>/dev/null | grep -q "Status: install ok installed"; then
    apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y $1 || exit 1
fi

if [ ! -f "$2" ]; then
    echo "Error: $2 not found." >&2
    exit 1
fi

if grep -qE '^[^#]*pam_pwquality\.so' $2; then
    sed -i -E '/^[^#]*pam_pwquality\.so/ { s/[[:space:]]+(minlen|minclass)=[^[:space:]]*//g; s/[[:space:]]*$//; s/$/ minlen=12 minclass=3/; }' $2
elif grep -qE '^[^#]*pam_unix\.so' $2; then
    sed -i -E '0,/^[^#]*pam_unix\.so/{ /^[^#]*pam_unix\.so/ s|^|password requisite pam_pwquality.so retry=3 minlen=12 minclass=3\n|; }' $2
else
    echo "password requisite pam_pwquality.so retry=3 minlen=12 minclass=3" >> $2
fi
