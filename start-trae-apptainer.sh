#!/usr/bin/env bash
set -euo pipefail

IMAGE="${IMAGE:-trae-ubuntu.sif}"
INSTANCE="${INSTANCE:-trae-wtb-dev}"
PORT="${PORT:-2222}"
HOST_CODE_DIR="${HOST_CODE_DIR:-/data/user_home/2025122004/2025122004/Project/G_matrix}"
CONTAINER_CODE_DIR="${CONTAINER_CODE_DIR:-$HOST_CODE_DIR}"

if ! command -v apptainer >/dev/null 2>&1; then
  echo "apptainer not found" >&2
  exit 1
fi

apptainer instance stop "$INSTANCE" >/dev/null 2>&1 || true

apptainer instance start \
  --fakeroot \
  --env "TRAE_SSH_PORT=$PORT" \
  --bind "$HOST_CODE_DIR:$CONTAINER_CODE_DIR" \
  "$IMAGE" \
  "$INSTANCE"

echo "Started Apptainer instance: $INSTANCE"
echo "SSH target for Trae: trae@<remote-server>:$PORT"
echo "Password: rsj123456."
echo
echo "Check logs:"
echo "  apptainer instance list"
echo "  apptainer logs instance://$INSTANCE"
