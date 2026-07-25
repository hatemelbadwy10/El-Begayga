#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DISTRIBUTE_PLATFORMS=ios "$ROOT_DIR/scripts/distribute_firebase.sh"
