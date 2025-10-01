#!/usr/bin/env bash
set -euo pipefail

# Run the site container locally
# Usage:
#   ./run_container.sh [image[:tag]] [container_name] [host_port]
# Defaults:
#   image -> ${DOCKERHUB_USERNAME}/html5-site:latest
#   container_name -> html5-site
#   host_port -> 8080

IMAGE="${1:-${DOCKERHUB_USERNAME:-}/html5-site:latest}"
CONTAINER_NAME="${2:-html5-site}"
HOST_PORT="${3:-8080}"

if [[ "$IMAGE" == "/"* ]]; then
  # fallback if DOCKERHUB_USERNAME was empty and IMAGE became "/html5-site:latest"
  echo "No valid image specified. Provide image as first arg or set DOCKERHUB_USERNAME."
  exit 1
fi

echo "Stopping and removing any existing container named $CONTAINER_NAME..."
docker rm -f "$CONTAINER_NAME" >/dev/null 2>&1 || true

echo "Running $IMAGE as container $CONTAINER_NAME on port $HOST_PORT -> 80"
docker run -d --name "$CONTAINER_NAME" -p "${HOST_PORT}:80" "$IMAGE"

echo "Container started. Open http://localhost:${HOST_PORT}/"