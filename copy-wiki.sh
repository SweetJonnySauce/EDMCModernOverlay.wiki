#!/usr/bin/env bash
set -euo pipefail

if (( $# > 1 )) || [[ ${1:-} == -h || ${1:-} == --help ]]; then
    echo "Usage: $0 [plugin-wiki-directory]"
    echo "Default: ~/edmc_plugins/EDMCModernOverlay/docs/wiki"
    echo "Prompts for the copy direction; overwrites matching files without deleting others."
    exit 0
fi

wiki_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
plugin_dir="${1:-$HOME/edmc_plugins/EDMCModernOverlay/docs/wiki}"

printf 'Local wiki: %s\nPlugin wiki: %s\n' "$wiki_dir" "$plugin_dir"
echo "1) Copy local wiki to plugin"
echo "2) Copy plugin wiki to local"
echo "q) Cancel"
read -r -p "Copy direction [1/2/q]: " direction
case "$direction" in
    1) source_dir="$wiki_dir"; destination="$plugin_dir" ;;
    2) source_dir="$plugin_dir"; destination="$wiki_dir" ;;
    q|Q) exit 0 ;;
    *) echo "Invalid direction; nothing copied." >&2; exit 1 ;;
esac

shopt -s nullglob
files=("$source_dir"/*.md)
if (( ${#files[@]} == 0 )); then
    printf 'No wiki pages found in %s; nothing copied.\n' "$source_dir" >&2
    exit 1
fi
if [[ -d "$source_dir/images" ]]; then
    files+=("$source_dir/images")
fi

mkdir -p -- "$destination"
cp -R -- "${files[@]}" "$destination/"
printf 'Copied wiki files from %s to %s\n' "$source_dir" "$destination"
