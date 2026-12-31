#!/bin/bash
ls -lR "$1" 2>/dev/null | awk '/^-/ {print $3}' | sort | uniq -c | sort -nr | head -n 1 | awk '{print $1, $2}'
