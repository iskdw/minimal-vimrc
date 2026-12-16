#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
cd "$ROOT_DIR"

fail() {
  printf 'check failed: %s\n' "$1" >&2
  exit 1
}

[ -f ".vimrc" ] || fail "missing .vimrc"
[ -f "install.sh" ] || fail "missing install.sh"
[ -f "config/settings.toml" ] || fail "missing config/settings.toml"

bash -n install.sh
bash -n tests/check.sh

python3 - <<'PY'
from pathlib import Path
import tomllib

path = Path("config/settings.toml")
with path.open("rb") as handle:
    data = tomllib.load(handle)

assert data["editor"]["line_numbers"] is True
assert data["editor"]["shift_width"] == 4
assert data["install"]["dry_run_flag"] == "--dry-run"
print("toml settings parsed")
PY

grep -q '^set number$' .vimrc || fail "line numbers not enabled"
grep -q '^set expandtab$' .vimrc || fail "expandtab not enabled"
grep -q '^set shiftwidth=4$' .vimrc || fail "shiftwidth is not 4"
grep -q '^set autoindent$' .vimrc || fail "autoindent not enabled"

TMP_DIR=$(mktemp -d)
trap 'rm -rf "$TMP_DIR"' EXIT

HOME="$TMP_DIR" ./install.sh --target "$TMP_DIR/.vimrc" >/dev/null
cmp -s .vimrc "$TMP_DIR/.vimrc" || fail "installer did not copy .vimrc"

HOME="$TMP_DIR" ./install.sh --target "$TMP_DIR/.vimrc" >/dev/null
if find "$TMP_DIR" -maxdepth 1 -name '.vimrc.bak.*' -print -quit | grep -q .; then
  fail "second install created a backup"
fi

DRY_FILE="$TMP_DIR/dry-run.vimrc"
HOME="$TMP_DIR" ./install.sh --dry-run --target "$DRY_FILE" >/dev/null
[ ! -e "$DRY_FILE" ] || fail "dry run wrote the target file"

printf 'old config\n' > "$TMP_DIR/.vimrc"
HOME="$TMP_DIR" ./install.sh --target "$TMP_DIR/.vimrc" >/dev/null
if ! find "$TMP_DIR" -maxdepth 1 -name '.vimrc.bak.*' -print -quit | grep -q .; then
  fail "backup was not created"
fi
cmp -s .vimrc "$TMP_DIR/.vimrc" || fail "installer did not replace old config"

printf 'all checks passed\n'
