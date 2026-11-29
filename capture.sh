#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

: "${CAPTURE_URL:?CAPTURE_URL is required}"
: "${CAPTURE_DIR:?CAPTURE_DIR is required}"

run_timed() {
  /usr/bin/time -p "$@"
}

export CAPTURE_URL CAPTURE_DIR
run_timed bash -n capture.sh
run_timed mkdir -p "$CAPTURE_DIR"

if [[ -n "${RUNTIME_DIR:-}" ]]; then
  exec /usr/bin/time -p node "$RUNTIME_DIR/scripts/default-capture.mjs"
fi

# Local fallback for a worker where RUNTIME_DIR is not exported.
RUNTIME_DIR="/home/runner/work/_temp/omgithub-runtime"
exec /usr/bin/time -p node "$RUNTIME_DIR/scripts/default-capture.mjs"
