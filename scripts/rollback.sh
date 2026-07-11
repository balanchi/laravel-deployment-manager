#!/bin/bash

set -e

#######################################
# Rollback
#######################################

rollback_release() {

    info "⏪ Starting rollback..."

    CURRENT=$(current_release)

    if [ -z "$CURRENT" ]; then

        error "Current release not found."

        exit 1

    fi

   RELEASES=()

while IFS= read -r RELEASE
do
    RELEASES+=("$RELEASE")

done <<< "$(find "$RELEASES_DIR" \
    -maxdepth 1 \
    -mindepth 1 \
    -type d \
    -printf "%f\n" \
    | sort -r)"

    FOUND=false

    PREVIOUS=""

    for RELEASE in "${RELEASES[@]}"
    do

        if $FOUND; then

            PREVIOUS="$RELEASE"

            break

        fi

        if [ "$RELEASE" = "$CURRENT" ]; then

            FOUND=true

        fi

    done

    if [ -z "$PREVIOUS" ]; then

        error "No previous release available."

        exit 1

    fi

    info "Current  : $CURRENT"

    info "Rollback : $PREVIOUS"

    ln -sfn \
        "$RELEASES_DIR/$PREVIOUS" \
        "$CURRENT_LINK"

    success "Rollback completed."

}
