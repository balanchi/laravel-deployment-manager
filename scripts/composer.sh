#!/bin/bash

set -e

#######################################
# Install Composer Dependencies
#######################################

composer_install() {

    cd "$RELEASE_PATH" || exit 1

    info "📦 Installing Composer packages..."

    $COMPOSER_BIN install \
        --no-dev \
        --prefer-dist \
        --optimize-autoloader \
        --no-interaction

}
