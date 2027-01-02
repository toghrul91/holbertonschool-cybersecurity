#!/bin/bash

if [ -z "$1" ] || [ -z "$2" ]; then
    echo "Usage: $0 <username> <ssh-public-key>" >&2
    exit 1
fi

if ! id "$1" >/dev/null 2>&1; then
    useradd -m -s /bin/bash "$1" || exit 1
fi

passwd -l "$1"

mkdir -p "/home/$1/.ssh"
chmod 700 "/home/$1/.ssh"

echo "$2" >> "/home/$1/.ssh/authorized_keys"
chmod 600 "/home/$1/.ssh/authorized_keys"

chown -R "$1:$1" "/home/$1/.ssh"
