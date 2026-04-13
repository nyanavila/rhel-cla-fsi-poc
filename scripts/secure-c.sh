#!/bin/bash
# FSI CLA Audit Wrapper
AUDIT_LOG="/var/log/cla-audit.log"
TIMESTAMP=$(date '+%Y-%m-%dT%H:%M:%S%z')
HOSTNAME=$(hostname -f)

touch "$AUDIT_LOG"
echo "[$TIMESTAMP] HOST=$HOSTNAME USER=$USER QUERY=$*" >> "$AUDIT_LOG"
RESPONSE=$(c "$@" 2>&1)
echo "$RESPONSE"
echo "[$TIMESTAMP] RESPONSE_START" >> "$AUDIT_LOG"
echo "$RESPONSE" >> "$AUDIT_LOG"
echo "[$TIMESTAMP] RESPONSE_END" >> "$AUDIT_LOG"
