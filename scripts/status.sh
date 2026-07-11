#!/bin/bash

set -e

#######################################
# Deployment Status
#######################################

deployment_status() {

    echo
    echo "========================================"
    echo "📊 Deployment Status"
    echo "========================================"
    echo

    echo "Project Root : $ROOT_DIR"
    echo

    echo "Current Link :"

    if [ -L "$CURRENT_LINK" ]; then
        echo "$(basename "$(readlink -f "$CURRENT_LINK")")"
        echo "Path : $(readlink -f "$CURRENT_LINK")"
    else
        echo "Not configured."
    fi

    echo
    echo "Available Releases"
    echo

    if [ -d "$RELEASES_DIR" ]; then

        ls -1dt "$RELEASES_DIR"/* 2>/dev/null \
        | while read release
        do
            echo "- $(basename "$release")"
        done

    else

        echo "No releases found."

    fi

    echo
    echo "Shared Directory"
    echo

    echo "$SHARED_DIR"

    echo
    echo "Backups"
    echo

    if ls "$BACKUP_DIR"/*.sql.gz >/dev/null 2>&1; then

        ls -lhtr "$BACKUP_DIR"/*.sql.gz | tail -5

    else

        echo "No backups found."

    fi

    echo
}
