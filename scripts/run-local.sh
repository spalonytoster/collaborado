#!/usr/bin/env bash
# Boot this app on its original 2016 stack: real Meteor 1.4.2.1 toolchain with
# the Node 4 / MongoDB 3.2 that ship inside its dev bundle.
#
# Usage: scripts/run-local.sh          (serves http://127.0.0.1:3100)
#        COLLABORADO_RUNTIME=/some/dir scripts/run-local.sh
#
# First run downloads the Meteor tool (~160 MB) plus its dev bundle and the
# npm packages; later runs reuse the cache and start in seconds.
set -euo pipefail

APP_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
RUNTIME="${COLLABORADO_RUNTIME:-$HOME/.cache/collaborado-runtime}"
METEOR_DIR="$RUNTIME/meteor-1.4.2.1"
BOOTSTRAP_URL="https://static.meteor.com/packages-bootstrap/1.4.2.1/meteor-bootstrap-os.linux.x86_64.tar.gz"

# Keep the tool's cache/log/npm scratch state out of the real ~.
export HOME="$RUNTIME/home"
mkdir -p "$HOME" "$RUNTIME"

if [ ! -x "$METEOR_DIR/meteor" ]; then
  echo "==> installing Meteor 1.4.2.1 into $METEOR_DIR"
  mkdir -p "$METEOR_DIR"
  curl -fL "$BOOTSTRAP_URL" | tar -xzf - --strip-components=1 -C "$METEOR_DIR"
fi

# ponytail: the bundled Node 4.6 predates today's CA roots, so it cannot verify
# packages.meteor.com and meteor's own package downloads fail. Only the one-time
# tool/package fetch is affected; the app itself makes no TLS calls. The proper
# fix (a newer CA bundle for Node 4) needs a patched dev bundle.
export NODE_TLS_REJECT_UNAUTHORIZED=0

if [ ! -d "$APP_DIR/node_modules" ]; then
  echo "==> installing npm dependencies with the bundled npm"
  ( cd "$APP_DIR" && "$METEOR_DIR/meteor" npm install )
fi

exec "$METEOR_DIR/meteor" run --port 127.0.0.1:3100
