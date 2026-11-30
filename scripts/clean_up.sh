#!/usr/bin/env bash

set -euo pipefail

SHRED="$HOME/scripts/shred_rm"

# Ensure shred_rm exists and is executable
if [[ ! -x "$SHRED" ]]; then
  echo "Error: $SHRED not found or not executable" >&2
  exit 1
fi

# List of files and globs to securely remove
TARGETS=(
  "$HOME/.zcompdump*"
  "$HOME/.nvimlog"
  "$HOME/.zsh_history"
  "$HOME/.bash_history"
  "$HOME/.lesshst"
  "$HOME/.mysql_history"
  "$HOME/.psql_history"
  "$HOME/.viminfo"
  "$HOME/.python_history"
  "$HOME/.sqlite_history"
  "$HOME/.Trash/*"
  "$HOME/.CFUserTextEncoding"
)

for target in "${TARGETS[@]}"; do
  for file in $target; do
    [[ -e "$file" ]] || continue
    echo "Shredding: $file"
    "$SHRED" "$file"
  done
done

