#!/usr/bin/env bash
# Safe example for staging preparation: build a local Docker image only.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
if [[ "${1:-}" != '--build-only' ]]; then
  echo 'Usage: scripts/deploy.sh --build-only' >&2
  echo 'No remote deployment or registry push is included. Adapt for your hosting provider.' >&2
  exit 2
fi
command -v docker >/dev/null || { echo 'Docker required' >&2; exit 1; }
[[ -f Dockerfile ]] || { echo 'Create a project-specific Dockerfile before running.' >&2; exit 2; }
[[ -n "${IMAGE_NAME:-}" ]] || { echo 'Set IMAGE_NAME to a local image name, e.g. myapp:staging.' >&2; exit 2; }
if [[ "$IMAGE_NAME" == *' '* ]]; then echo 'Invalid IMAGE_NAME' >&2; exit 2; fi
echo "Building local image: $IMAGE_NAME"
docker build --pull -t "$IMAGE_NAME" .
echo 'Image built locally. Run staged smoke tests; configure deployment and rollback separately.'
