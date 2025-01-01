#!/bin/sh
# Minimal entry point referenced by the Dockerfile's CMD. The actual
# behaviour is irrelevant — what matters is that the Dockerfile builds
# *without* a recognised dependency-install RUN.

set -eu

PORT="${PORT:-8080}"
echo "fixture server listening on :${PORT}"
exec sleep infinity
