## jq (json-prettify)

Alpine (`alpine:3.20`) with `jq` installed. It prettifies JSON files **in place**
(or just validates them with `--check`). Prettifying is equivalent to:

```bash
tmp="$(mktemp)" && jq '.' input.json > "$tmp" && mv "$tmp" input.json
```

**Files**
- `jq/Dockerfile` – image definition
- `jq/prettify.sh` – entrypoint script (installed as `/usr/local/bin/prettify`), supports `--check`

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

**Validate only** (`--check` / `-c`, files are not modified)
```bash
docker run --rm -v "$(pwd):/data" json-prettify --check config.json other.json
# valid: config.json
# invalid: other.json      -> exit code 1
```
Uses `jq empty <file>`, which parses the JSON without printing anything. Handy in CI:
```bash
docker run --rm -v "$(pwd):/data" json-prettify -c *.json || echo "found invalid JSON"
```

**Try it**
```bash
mkdir -p /tmp/json-demo && cd /tmp/json-demo

# A valid, minified file
echo '{"name":"demo","tags":["docker","jq"],"config":{"port":8080}}' > valid.json

# An invalid file (trailing comma, missing comma, single quotes)
cat > invalid.json <<'JSON'
{
  "tags": ["docker", "jq",],
  "enabled": true
  "owner": 'me'
}
JSON

docker run --rm -v "$(pwd):/data" json-prettify --check valid.json invalid.json
# valid: valid.json
# jq: parse error: Expected another array element at line 2, column 27
# invalid: invalid.json

docker run --rm -v "$(pwd):/data" json-prettify valid.json
cat valid.json      # now indented
```
`jq` stops at the first error in a file, so fix it and re-run `--check` to find the next one.

**Notes**
- Invalid JSON is left unchanged and the container exits with code 1.
- The file is overwritten in place (not replaced with `mv`), so its owner and
  permissions stay the same and single-file bind mounts work.
