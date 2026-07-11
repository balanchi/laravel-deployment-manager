#!/bin/bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")" && pwd)"

source "$ROOT_DIR/scripts/config.sh"
source "$ROOT_DIR/scripts/helpers.sh"
source "$ROOT_DIR/scripts/composer.sh"
source "$ROOT_DIR/scripts/artisan.sh"
source "$ROOT_DIR/scripts/backup.sh"
source "$ROOT_DIR/scripts/releases.sh"
source "$ROOT_DIR/scripts/lock.sh"
source "$ROOT_DIR/scripts/status.sh"
source "$ROOT_DIR/scripts/rollback.sh"

#######################################
# Help
#######################################

show_help() {

    echo
    echo "========================================"
    echo "🚀 Laravel Deployment Manager"
    echo "========================================"
    echo

    echo "Usage:"
    echo "  ./deploy.sh [option]"
    echo

    echo "Options:"
    echo

    echo "  --status"
    echo "      Show current deployment status"
    echo "      نمایش وضعیت نسخه فعال"
    echo

    echo "  --rollback"
    echo "      Rollback to previous release"
    echo "      بازگشت به نسخه قبلی"
    echo

    echo "  --unlock"
    echo "      Remove deployment lock"
    echo "      حذف قفل استقرار"
    echo

    echo "  --seed"
    echo "      Run database seeders after migration"
    echo "      اجرای Seeder دیتابیس بعد از Migration"
    echo

    echo "  --help"
    echo "      Show this help message"
    echo "      نمایش این راهنما"
    echo

    echo "========================================"
    echo

}

#######################################
# CLI Options
#######################################

case "${1:-}" in

    --unlock)

        force_unlock

        success "Deployment lock removed."

        exit 0

        ;;

    --status)

        deployment_status

        exit 0

        ;;

    --rollback)

        rollback_release

        exit 0

        ;;
    --help)

        show_help

        exit 0

        ;;
esac

echo
echo "========================================"
echo "🚀 Laravel Deploy Script"
echo "========================================"
echo

START_TIME=$(date +%s)

info "Starting deployment..."

#######################################
# Validate Environment
#######################################

if [ ! -f ".env" ]; then
    error "❌ .env file not found!"
    exit 1
fi

echo "🌿 Branch : $(git -C "$ROOT_DIR" branch --show-current)"
echo "📝 Commit : $(git -C "$ROOT_DIR" rev-parse --short HEAD)"
echo

#######################################
# Acquire Deployment Lock
#######################################

acquire_lock
trap release_lock EXIT

#######################################
# Ensure Working Tree Is Clean
#######################################

if ! git -C "$ROOT_DIR" diff --quiet || ! git -C "$ROOT_DIR" diff --cached --quiet; then
    error "❌ Working tree is not clean."
    git -C "$ROOT_DIR" status --short
    exit 1
fi

#######################################
# Backup
#######################################

backup_database

#######################################
# Prepare Release
#######################################

create_release

enter_release

info "📂 Working inside release"

#######################################
# Composer
#######################################

composer_install

#######################################
# Database
#######################################

artisan_migrate

if [ "${1:-}" = "--seed" ]; then
    artisan_seed
fi

#######################################
# Laravel
#######################################

artisan_storage_link

artisan_clear_cache

artisan_build_cache

artisan_health_check

#######################################
# Activate Release
#######################################

activate_release
write_deploy_log
#######################################
# Cleanup
#######################################

cleanup_old_releases

#######################################
# Finish
#######################################

END_TIME=$(date +%s)
ELAPSED=$((END_TIME - START_TIME))

echo
echo "========================================"
success "✅ Deployment completed successfully!"
echo "⏱ Total time : ${ELAPSED} seconds"
echo "📝 Commit     : $(git -C "$ROOT_DIR" rev-parse --short HEAD)"
echo "========================================"
echo
