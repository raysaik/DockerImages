#!/bin/sh
# Prettify one or more JSON files in place:
#   tmp="$(mktemp)" && jq '.' file > "$tmp" && <replace file>
set -eu

[ "$#" -gt 0 ] || { echo "usage: prettify <file.json> [more.json ...]" >&2; exit 1; }

status=0
for f in "$@"; do
    if [ ! -f "$f" ]; then
        echo "error: $f not found" >&2; status=1; continue
    fi
    tmp="$(mktemp)"
    if jq '.' "$f" > "$tmp"; then
        # Overwrite contents instead of mv: keeps the file's owner/permissions
        # and works when the file itself is bind-mounted.
        cat "$tmp" > "$f"
        echo "prettified: $f"
    else
        echo "error: $f is not valid JSON, left unchanged" >&2
        status=1
    fi
    rm -f "$tmp"
done
exit "$status"
