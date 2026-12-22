#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TAG="v0.1.18-nightly.20261222.6614"
REPO_URL="${T3CODE_REPO_URL:-https://github.com/pingdotgg/t3code.git}"
SRC="${T3CODE_CURSOR_CRIMSON_SRC:-$HOME/.t3/custom-frontends/cursor-crimson-src}"
PATCH="$ROOT/patches/cursor-crimson.patch"

if ! command -v vp >/dev/null 2>&1; then
  echo "Vite+ (vp) is required. Install it with: curl -fsSL https://vite.plus | bash" >&2
  exit 1
fi

if [ -d "$SRC/.git" ]; then
  echo "Using existing checkout at $SRC"
  if git -C "$SRC" apply --reverse --check "$PATCH" >/dev/null 2>&1; then
    echo "Patch already applied."
  else
    git -C "$SRC" apply "$PATCH"
  fi
else
  mkdir -p "$(dirname "$SRC")"
  git clone --depth 1 --branch "$TAG" "$REPO_URL" "$SRC"
  git -C "$SRC" apply "$PATCH"
fi

(cd "$SRC" && vp i)
(cd "$SRC/apps/web" && vp build)

DIST="$SRC/apps/web/dist"
echo
echo "Build complete."
echo "In T3 Code open View -> Use Custom Frontend... and select:"
echo "  $DIST"
