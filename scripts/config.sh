#!/bin/bash

#######################################
# Application Configuration
#######################################

# Root directory of Laravel project
APP_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# Application name (used for backup names)
APP_NAME="$(basename "$APP_ROOT")"


#######################################
# Git Repository Configuration
#######################################

# Example:
# REPOSITORY_URL="https://github.com/user/project.git"

REPOSITORY_URL="${REPOSITORY_URL:-}"

DEPLOY_BRANCH="${DEPLOY_BRANCH:-main}"


#######################################
# PHP & Composer
#######################################

PHP_BIN="${PHP_BIN:-php}"

COMPOSER_BIN="${COMPOSER_BIN:-composer}"


#######################################
# Deployment Root
#######################################

# Default deployment directory
# Can be overridden by environment variable

DEPLOY_ROOT="${DEPLOY_ROOT:-$HOME/deployment}"


#######################################
# Deployment Directories
#######################################

RELEASES_DIR="$DEPLOY_ROOT/releases"

SHARED_DIR="$DEPLOY_ROOT/shared"

CURRENT_LINK="$DEPLOY_ROOT/current"

LOCKS_DIR="$DEPLOY_ROOT/locks"


#######################################
# Backup Configuration
#######################################

BACKUP_DIR="$DEPLOY_ROOT/backups"

BACKUP_RETENTION_DAYS=30


#######################################
# Deployment Features
#######################################

ENABLE_BACKUP=true

ENABLE_MIGRATION=true

ENABLE_CACHE=true

ENABLE_STORAGE_LINK=true


#######################################
# Notifications
#######################################

ENABLE_EMAIL_NOTIFICATION=false

ENABLE_TELEGRAM_NOTIFICATION=false


#######################################
# Release Retention
#######################################

# Number of releases to keep

KEEP_RELEASES=5


#######################################
# Logs
#######################################

LOG_DIR="$DEPLOY_ROOT/logs"