#!/usr/bin/env bash
set -euo pipefail

# A minimal manual release helper.
# - bumps a version file if you have one (optional)
# - creates an annotated git tag and pushes it

if ! command -v git >/dev/null; then
  echo "git not found" >&2
  exit 2
fi

VERSION=${1:-}
if [[ -z "$VERSION" ]]; then
  echo "usage: scripts/release.sh <version>" >&2
  echo "example: scripts/release.sh 0.1.0" >&2
  exit 2
fi

git status --porcelain

echo "Tagging v$VERSION"
git tag -a "v$VERSION" -m "v$VERSION"

echo "Pushing tag"
git push origin "v$VERSION"

echo "Done. GitHub Actions (release.yml) should publish the release." 
