#!/bin/bash

set -e

#######################################
# Release Management
#######################################

#######################################
# Generate Release Name
#######################################

generate_release_name() {

    date +"%Y%m%d_%H%M%S"

}

#######################################
# Ensure Release Directories
#######################################

prepare_release_directories() {

    mkdir -p "$RELEASES_DIR"
    mkdir -p "$SHARED_DIR"
    mkdir -p "$LOCKS_DIR"
    mkdir -p "$LOG_DIR"
}

#######################################
# Create Release Directory
#######################################

create_release_directory() {

    RELEASE_NAME=$(generate_release_name)

    RELEASE_PATH="$RELEASES_DIR/$RELEASE_NAME"

    mkdir -p "$RELEASE_PATH"

    export RELEASE_NAME
    export RELEASE_PATH

    info "📦 Release : $RELEASE_NAME"

}

#######################################
# Clone Repository
#######################################

clone_repository() {

    info "📥 Cloning repository..."

    git clone \
        --depth 1 \
        --branch "$DEPLOY_BRANCH" \
        "$REPOSITORY_URL" \
        "$RELEASE_PATH"

}

#######################################
# Create Release
#######################################

create_release() {

    prepare_release_directories

    create_shared_directories

    prepare_shared_env

    create_release_directory

    clone_repository

    link_shared_env

    link_shared_storage

    link_shared_bootstrap_cache

}
enter_release() {

    cd "$RELEASE_PATH" || exit 1

    info "📂 Working directory:"
    info "$RELEASE_PATH"

}
#######################################
# Create Shared Directories
#######################################

create_shared_directories() {

    mkdir -p "$SHARED_DIR/storage/app/public"

    mkdir -p "$SHARED_DIR/storage/app"

    mkdir -p "$SHARED_DIR/storage/framework"

    mkdir -p "$SHARED_DIR/storage/framework/cache"

    mkdir -p "$SHARED_DIR/storage/framework/sessions"

    mkdir -p "$SHARED_DIR/storage/framework/views"

    mkdir -p "$SHARED_DIR/storage/logs"

    mkdir -p "$SHARED_DIR/bootstrap/cache"

    mkdir -p "$SHARED_DIR/public"

}

#######################################
# Prepare Shared Environment File
#######################################

prepare_shared_env() {

    if [ ! -f "$SHARED_DIR/.env" ]; then

        info "📄 Copying .env to shared directory..."

        cp "$APP_ROOT/.env" "$SHARED_DIR/.env"

    fi

}
#######################################
# Link Shared Environment
#######################################

link_shared_env() {

    rm -f "$RELEASE_PATH/.env"

    ln -s "$SHARED_DIR/.env" "$RELEASE_PATH/.env"

}
#######################################
# Link Shared Storage
#######################################

link_shared_storage() {

    rm -rf "$RELEASE_PATH/storage"

    ln -s "$SHARED_DIR/storage" "$RELEASE_PATH/storage"

}
#######################################
# Link Shared Bootstrap Cache
#######################################

link_shared_bootstrap_cache() {

    rm -rf "$RELEASE_PATH/bootstrap/cache"

    mkdir -p "$SHARED_DIR/bootstrap"

    mkdir -p "$SHARED_DIR/bootstrap/cache"

    ln -s "$SHARED_DIR/bootstrap/cache" \
          "$RELEASE_PATH/bootstrap/cache"

}
#######################################
# Activate Release
#######################################

activate_release() {

    info "🔀 Switching current release..."

    ln -sfn "$RELEASE_PATH" "$CURRENT_LINK"

}
#######################################
# Cleanup Old Releases
#######################################

cleanup_old_releases() {

    info "🧹 Cleaning old releases..."

    cd "$RELEASES_DIR" || exit 1

    ls -1dt */ 2>/dev/null \
        | tail -n +"$((KEEP_RELEASES + 1))" \
        | xargs -r rm -rf

    success "Old releases cleaned."

}
#######################################
# Current Release
#######################################

current_release() {

    if [ ! -L "$CURRENT_LINK" ]; then

        return 1

    fi

    basename "$(readlink -f "$CURRENT_LINK")"

}
#######################################
# Deployment Log
#######################################

write_deploy_log() {

    {

        echo "----------------------------------------"
        echo "Date      : $(date)"
        echo "Release   : $RELEASE_NAME"
        echo "Commit    : $(git -C "$ROOT_DIR" rev-parse --short HEAD)"
        echo "Branch    : $(git -C "$ROOT_DIR" branch --show-current)"
        echo

    } >> "$LOG_DIR/deploy.log"

}
#######################################
# Current Application Path
#######################################

current_application_path() {

    if [ -L "$APP_ROOT" ]; then
        readlink -f "$APP_ROOT"
    else
        echo "$APP_ROOT"
    fi

}
