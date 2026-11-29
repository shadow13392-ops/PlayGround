#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$PROJECT_DIR"

PORT="${PORT:-3000}"
WEB_DIR="$PROJECT_DIR/dist"
METADATA_DIR="${OPENCODE_WEB_DIR:-/home/runner/work/_temp/omgithub-web}"

run_timed() {
  /usr/bin/time -p "$@"
}

run_timed mkdir -p "$WEB_DIR" "$METADATA_DIR"

# This project is a dependency-free static HTML application.
run_timed rm -rf "$WEB_DIR"
run_timed mkdir -p "$WEB_DIR"
run_timed cp -f "$PROJECT_DIR/index.html" "$WEB_DIR/index.html"

mkdir -p "$METADATA_DIR"
printf '%s' '{"project":"'"$PROJECT_DIR"'","directory":"'"$WEB_DIR"'"}' > "$METADATA_DIR/deployment-output.json"

exec python3 -m http.server "$PORT" --bind 0.0.0.0 --directory "$WEB_DIR"
