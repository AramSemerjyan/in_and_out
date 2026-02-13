#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

MODE="${1:-build}"

case "$MODE" in
  build)
    echo "Running build_runner build..."
    dart run build_runner build --delete-conflicting-outputs
    ;;
  watch)
    echo "Running build_runner watch..."
    dart run build_runner watch --delete-conflicting-outputs
    ;;
  clean)
    echo "Cleaning generated files and rebuilding..."
    dart run build_runner clean
    dart run build_runner build --delete-conflicting-outputs
    ;;
  *)
    echo "Usage: ./generate_g.dart.sh [build|watch|clean]"
    exit 1
    ;;
esac
