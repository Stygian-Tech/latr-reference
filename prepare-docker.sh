#!/usr/bin/env bash
# Stage sibling latr-kit into vendor/ for gateway-local Docker/Fly builds.
set -euo pipefail

SERVICE_DIR="$(cd "$(dirname "$0")" && pwd)"
LATR_KIT="$(cd "$SERVICE_DIR/../latr-kit" && pwd)"
VENDOR="$SERVICE_DIR/vendor/latr-kit"

mkdir -p "$SERVICE_DIR/vendor"
rsync -a --delete \
  --exclude '.build/' \
  --exclude '.swiftpm/' \
  --exclude 'Package.resolved' \
  "$LATR_KIT/" "$VENDOR/"

echo "Staged LatrKit for Docker build at $VENDOR"
