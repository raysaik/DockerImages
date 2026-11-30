#!/bin/sh
# Prettify or validate JSON files.
#   prettify <file.json> [...]           prettify in place
#   prettify --check <file.json> [...]   only check the JSON is valid (no changes)
set -eu

usage() {
    echo "usage: prettify [--check] <file.json> [more.json ...]" >&2
    exit 1
}

mode=prettify
if [ "${1:-}" = "--check" ] || [ "${1:-}" = "-c" ]; then
    mode=check
    shift
fi

[ "$#" -gt 0 ] || usage

status=0
for f in "$@"; do
    if [ ! -f "$f" ]; then
        echo "error: $f not found" >&2; status=1; continue
    fi

    if [ "$mode" = check ]; then
        # 'jq empty' parses the input and prints nothing; non-zero exit on invalid JSON
        if jq empty "$f"; then
            echo "valid: $f"
        else
            echo "invalid: $f" >&2
            status=1
        fi
        continue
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
