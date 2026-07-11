#!/bin/bash

set -e

#######################################
# Run Laravel Migrations
#######################################

artisan_migrate() {

    cd "$RELEASE_PATH" || exit 1

    info "🗄 Running database migrations..."

    $PHP_BIN artisan migrate --force

}

#######################################
# Run Database Seeders
#######################################

artisan_seed() {

    cd "$RELEASE_PATH" || exit 1

    info "🌱 Running database seeders..."

    $PHP_BIN artisan db:seed --force

}

#######################################
# Create Storage Link
#######################################

artisan_storage_link() {

    cd "$RELEASE_PATH" || exit 1

    info "🔗 Linking shared storage..."

    rm -rf public/storage

    mkdir -p "$SHARED_DIR/storage/app/public"

    ln -s "$SHARED_DIR/storage/app/public" public/storage

    success "Storage linked to shared directory."

}

#######################################
# Clear Laravel Caches
#######################################

artisan_clear_cache() {

    cd "$RELEASE_PATH" || exit 1

    info "🧹 Clearing caches..."

    $PHP_BIN artisan optimize:clear

}

#######################################
# Build Laravel Caches
#######################################

artisan_build_cache() {

    cd "$RELEASE_PATH" || exit 1

    info "⚡ Building caches..."

    $PHP_BIN artisan config:cache
    $PHP_BIN artisan route:cache
    $PHP_BIN artisan view:cache
    $PHP_BIN artisan event:cache

}
#######################################
# Health Check
#######################################

artisan_health_check() {

    cd "$RELEASE_PATH" || exit 1

    info "🩺 Running health check..."

    $PHP_BIN artisan about >/dev/null

    success "Health check passed."

}
