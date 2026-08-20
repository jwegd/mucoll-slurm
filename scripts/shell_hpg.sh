#!/bin/bash
# Open an interactive shell in the mucoll-spack v3.0 container on HiPerGator.
# Usage: source scripts/shell.sh    (run from an interactive/worker node)

# Keep Apptainer temp/cache out of the home directory.
export APPTAINER_TMPDIR="/blue/avery/jwe23a.fsu/apptainer_tmp"
export APPTAINER_CACHEDIR="/blue/avery/jwe23a.fsu/apptainer_cache"
mkdir -p "$APPTAINER_TMPDIR"
mkdir -p "$APPTAINER_CACHEDIR"

# Source the shared config to find the local SIF.
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" && pwd)"
source "$SCRIPT_DIR/../config.sh"

if [ -f "$IMAGE" ]; then
    apptainer shell --cleanenv --bind "$DATA_BIND,$WORK_DIR" "$IMAGE"
else
    echo "Local SIF $IMAGE not found; pulling v3.0 from ghcr.io..."
    apptainer shell --cleanenv \
        docker://ghcr.io/muoncollidersoft/mucoll-sim-ubuntu24:v3.0
fi