#!/usr/bin/env bash
set -euo pipefail

# Generate diff between latest tag and HEAD
# Include changes from /ghost/core and /ghost/admin
# Exclude this script itself

LATEST_TAG=$(git describe --abbrev=0)
PATCH_FILE="ghost.patch"

git diff "$LATEST_TAG"...HEAD \
  -- \
  'ghost/core/**/*' \
  'ghost/admin/**/*' \
  ':!generate_patch.sh' \
  | sed -e 's/ghost\/core/current\/core/g' \
        -e 's/ghost\/admin/current\/admin/g' \
  > "$PATCH_FILE"

echo "✅ Patch generated: $PATCH_FILE"
