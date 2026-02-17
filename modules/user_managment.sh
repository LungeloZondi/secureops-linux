#!/bin/bash

# ==========================================
# SecureOps - User Management Module
# ==========================================

LOG_FILE="logs/user_management.log"

create_user() {
    USERNAME="$1"

    if id "$USERNAME" &>/dev/null; then
        echo "[INFO] User $USERNAME already exists." | tee -a "$LOG_FILE"
    else
        useradd -m -s /bin/bash "$USERNAME"
        passwd -e "$USERNAME"
        echo "[SUCCESS] User $USERNAME created and password reset enforced." | tee -a "$LOG_FILE"
    fi
}

if [ -z "$1" ]; then
    echo "Usage: $0 <username>"
    exit 1
fi

create_user "$1"

