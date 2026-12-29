#!/bin/sh

# Stop if any command fails
set -e

if [ "$#" -ne 2 ]; then
  echo "Usage: ./builder.sh <github-repo> <docker-image>"
  exit 1
fi

GITHUB_REPO="$1"
DOCKER_IMAGE="$2"

# Clone into a temporary folder that is deleted when the script ends
TMP_DIR=$(mktemp -d)
trap 'rm -rf "$TMP_DIR"' EXIT

git clone "https://github.com/$GITHUB_REPO" "$TMP_DIR"
docker build -t "$DOCKER_IMAGE" "$TMP_DIR"
docker push "$DOCKER_IMAGE"
