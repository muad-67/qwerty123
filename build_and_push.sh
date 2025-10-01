#!/usr/bin/env bash
set -euo pipefail

# Build and push script for Docker Hub.
# Usage:
#   ./build_and_push.sh [image[:tag]]
# Environment:
#   DOCKERHUB_USERNAME - used when no image arg provided
#   DOCKERHUB_PASSWORD - optional, if set will be used for non-interactive login

if [ $# -ge 1 ]; then
  IMAGE="$1"
else
  if [ -z "${DOCKERHUB_USERNAME:-}" ]; then
    echo "Either pass image name arg or set DOCKERHUB_USERNAME"
    echo "Example: DOCKERHUB_USERNAME=myuser ./build_and_push.sh"
    exit 1
  fi
  IMAGE="${DOCKERHUB_USERNAME}/html5-site:latest"
fi

# Validate image name includes a namespace (username or org)
if [[ "$IMAGE" != *"/"* ]]; then
  echo "ERROR: image name must include a namespace: username/repo:tag"
  echo "Example: docker build -t yourhub/html5-site:latest ."
  exit 1
fi

echo "Building image: $IMAGE"
docker build -t "$IMAGE" .

echo "Logging in to Docker Hub as ${DOCKERHUB_USERNAME:-<interactive>}"
if [ -n "${DOCKERHUB_PASSWORD:-}" ]; then
  echo "$DOCKERHUB_PASSWORD" | docker login -u "$DOCKERHUB_USERNAME" --password-stdin
else
  # fallback to interactive login (will prompt for password)
  if [ -n "${DOCKERHUB_USERNAME:-}" ]; then
    docker login -u "$DOCKERHUB_USERNAME"
  else
    docker login
  fi
fi

echo "Pushing image: $IMAGE"
if ! docker push "$IMAGE"; then
  echo ""
  echo "Push failed. Common causes and fixes:"
  echo "  - Not logged in or wrong credentials: run 'docker login' and retry."
  echo "  - Image tag owner mismatch: ensure the image is tagged with your Docker Hub username (yourhub/repo:tag)."
  echo "      Example: docker tag local-image:latest yourhub/html5-site:latest"
  echo "  - Repository permissions: make sure the repo exists or that you have push rights (create it on https://hub.docker.com if needed)."
  echo ""
  echo "Quick debug info (if available):"
  docker info 2>/dev/null | sed -n '1,20p' || true
  exit 1
fi

echo "Done. Pushed $IMAGE"