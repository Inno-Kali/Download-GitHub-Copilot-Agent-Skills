#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
if [[ -f package.json ]]; then
  command -v npm >/dev/null || { echo 'npm required' >&2; exit 1; }
  if [[ -f package-lock.json ]]; then npm ci; else echo 'No package-lock.json; use the repository package manager and lockfile.' >&2; exit 1; fi
  for target in lint typecheck test build; do
    if node -e "process.exit(Object.prototype.hasOwnProperty.call(require('./package.json').scripts||{}, process.argv[1])?0:1)" "$target"; then
      npm run "$target"
    else
      echo "Skipping: no $target script"
    fi
  done
else
  echo 'No package.json found: customise scripts/check.sh for your project stack.' >&2
  exit 2
fi
