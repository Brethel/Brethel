#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."
command -v inkscape >/dev/null || { echo 'Inkscape is required (Debian: sudo apt install inkscape fonts-dejavu-core)' >&2; exit 1; }
render() {
    local source=$1 output=$2 width=$3 height=$4
    inkscape "$source" --export-filename="$output" --export-width="$width" --export-height="$height"
    printf 'RENDER  %s\n' "$output"
}
render assets/cover.svg assets/cover.png 1200 400
render ../branding/assets/avatar.svg assets/avatar.png 512 512
render assets/welcome-post.svg assets/welcome-post.png 1080 1080
render assets/social-preview.svg assets/social-preview.png 600 300
