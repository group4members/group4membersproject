#!/bin/bash


source .env


LOG_FILE="transfer_log.txt"

SRC="$1"
if [ ! -f "$SRC" ]; then
    echo "$(date) -  ERROR: File '$SRC' not found." | tee -a "$LOG_FILE"
    exit 1
fi


if [ ! -f "$SSH_KEY" ]; then
    echo "$(date) -  ERROR: SSH key '$SSH_KEY' not found." | tee -a "$LOG_FILE"
    exit 1
fi


echo "$(date) -  Starting transfer of '$SRC' to '$DEST_USER@$DEST_IP'..." | tee -a "$LOG_FILE"

scp -i "$SSH_KEY" "$SRC" "$DEST_USER@$DEST_IP:~/"

if [ $? -eq 0 ]; then
    echo "$(date) -  SUCCESS: File transferred." | tee -a "$LOG_FILE"
else
    echo "$(date) -  ERROR: Transfer failed." | tee -a "$LOG_FILE"
fi
