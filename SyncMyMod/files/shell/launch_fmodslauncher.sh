#!/bin/sh
PATH=/fs/rwdata/dev:/fs/mp/scripts/fmods:/fs/mp/apps/fmods:$PATH
FMODS_SCRIPTS_DIR="/fs/mp/scripts/fmods"
FMODS_BIN_DIR="/fs/mp/apps/fmods"

# Execute shell scripts
for script in "$FMODS_SCRIPTS_DIR"/*.sh; do
    [ -e "$script" ] || continue
    if [ -f "$script" ]; then
        "$script" &
    fi
done

# Execute binaries
for bin in "$FMODS_BIN_DIR"/*; do
    [ -e "$bin" ] || continue
    if [ -f "$bin" ]; then
        "$bin" &
    fi
done
