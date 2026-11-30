## jq (json-prettify)

Alpine (`alpine:3.20`) with `jq` installed. It prettifies JSON files **in place**,
equivalent to:

```bash
tmp="$(mktemp)" && jq '.' input.json > "$tmp" && mv "$tmp" input.json
```

**Files**
- `jq/Dockerfile` – image definition
- `jq/prettify.sh` – entrypoint script (installed as `/usr/local/bin/prettify`)

**Build**
```bash
cd jq
docker build -t json-prettify .
```

**Run** (mount the directory holding your JSON at `/data`)
```bash
# Prettify ./input.json (default)
docker run --rm -v "$(pwd):/data" json-prettify

# Prettify specific files
docker run --rm -v "$(pwd):/data" json-prettify config.json other.json

# Mount a single file
docker run --rm -v "$(pwd)/config.json:/data/config.json" json-prettify config.json
```

**Notes**
- Invalid JSON is left unchanged and the container exits with code 1.
- The file is overwritten in place (not replaced with `mv`), so its owner and
  permissions stay the same and single-file bind mounts work.
