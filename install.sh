#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
SOURCE_FILE="${SCRIPT_DIR}/.vimrc"
TARGET_FILE="${HOME}/.vimrc"
DRY_RUN=0

usage() {
  cat <<'EOF'
Usage: ./install.sh [--dry-run] [--target PATH]

Copies the repository .vimrc to your home directory.
The installer backs up an existing target file before replacing it.
EOF
}

while [ "$#" -gt 0 ]; do
  case "$1" in
    --dry-run)
      DRY_RUN=1
      shift
      ;;
    --target)
      if [ "$#" -lt 2 ]; then
        printf 'missing value for --target\n' >&2
        exit 2
      fi
      TARGET_FILE="$2"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      printf 'unknown option: %s\n' "$1" >&2
      exit 2
      ;;
  esac
done

if [ ! -f "$SOURCE_FILE" ]; then
  printf 'source file not found: %s\n' "$SOURCE_FILE" >&2
  exit 1
fi

TARGET_DIR=$(dirname -- "$TARGET_FILE")
mkdir -p -- "$TARGET_DIR"

if [ -f "$TARGET_FILE" ] && cmp -s -- "$SOURCE_FILE" "$TARGET_FILE"; then
  printf 'already installed: %s\n' "$TARGET_FILE"
  exit 0
fi

if [ "$DRY_RUN" -eq 1 ]; then
  printf 'would install %s to %s\n' "$SOURCE_FILE" "$TARGET_FILE"
  exit 0
fi

if [ -f "$TARGET_FILE" ]; then
  BACKUP_FILE="${TARGET_FILE}.bak.$(date +%Y%m%d%H%M%S)"
  cp -p -- "$TARGET_FILE" "$BACKUP_FILE"
  printf 'backup written: %s\n' "$BACKUP_FILE"
fi

cp -- "$SOURCE_FILE" "$TARGET_FILE"
printf 'installed: %s\n' "$TARGET_FILE"
