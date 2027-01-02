#!/bin/bash

CONFIG="$1"

if [ -z "$CONFIG" ] || [ ! -f "$CONFIG" ]; then
    echo "Usage: $0 <path-to-sshd_config>" >&2
    exit 1
fi

TMP="$(mktemp)"
trap 'rm -f "$TMP"' EXIT

{
    echo "PermitRootLogin no"
    echo "PasswordAuthentication no"
    echo "PubkeyAuthentication yes"
    sed -E '/^[[:space:]]*#?[[:space:]]*(PermitRootLogin|PasswordAuthentication|PubkeyAuthentication)[[:space:]=]+/Id' "$CONFIG"
} > "$TMP"

if sshd -t -f "$TMP"; then
    cat "$TMP" > "$CONFIG"
    systemctl reload ssh
else
    echo "Invalid SSH configuration; changes were not applied." >&2
    exit 1
fi
