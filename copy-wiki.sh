#!/usr/bin/env bash
set -euo pipefail

if (( $# > 1 )) || [[ ${1:-} == -h || ${1:-} == --help ]]; then
    echo "Usage: $0 [destination]"
    echo "Default: ~/edmc_plugins/EDMCModernOverlay/docs/wiki"
    exit 0
fi

source_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
destination="${1:-~/edmc_plugins/EDMCModernOverlay/docs/wiki}"

mkdir -p -- "$destination"
cp -R -- "$source_dir"/*.md "$source_dir/images" "$destination/"
printf 'Copied wiki pages and images to %s\n' "$destination"
