#!/bin/sh
# Install only the Qingfeng skin. LMS and its current skin are left running.
set -eu
cd "$(dirname "$0")"
root=${1:-/usr/share/squeezeboxserver/HTML}
dest="$root/Qingfeng"
if [ ! -f "$root/Default/index.html" ] || [ ! -d "$root/EN" ]; then
    echo "LMS HTML directory not found. Usage: sh install.sh /path/to/HTML" >&2
    exit 1
fi
if [ -L "$dest" ] || { [ -e "$dest" ] && [ ! -f "$dest/.breeze" ]; }; then
    echo "Qingfeng already exists and is not managed by this installer." >&2
    exit 1
fi
test -s qingfeng.html && test -s skinconfig.yml || exit 1
install -d -m 0755 "$dest"
install -m 0644 skinconfig.yml "$dest/skinconfig.yml"
install -m 0644 qingfeng.html "$dest/index.html"
touch "$dest/.breeze"
printf '%s\n' "Qingfeng installed. Open /Qingfeng/ on your LMS server."
