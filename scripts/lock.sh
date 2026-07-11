#!/bin/bash

#######################################
# Deployment Lock
#######################################

LOCK_FILE="$LOCKS_DIR/deploy.lock"

acquire_lock() {

    mkdir -p "$LOCKS_DIR"

    if [ -f "$LOCK_FILE" ]; then

        error "Deployment is already running."

        cat "$LOCK_FILE"

        exit 1

    fi

    cat > "$LOCK_FILE" <<EOF
PID=$$
USER=$(whoami)
HOST=$(hostname)
DATE=$(date '+%Y-%m-%d %H:%M:%S')
BRANCH=$(git branch --show-current)
COMMIT=$(git rev-parse --short HEAD)
EOF

}

release_lock() {

    rm -f "$LOCK_FILE"

}

force_unlock() {

    rm -f "$LOCK_FILE"

}
