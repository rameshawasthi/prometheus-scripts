#!/usr/bin/env bash
# Validate existing legacy scripts without executing or installing anything.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
for script in prometheus.sh Node-exporter.sh alertmanager.sh mailserver.sh; do
  test -f "$root/$script"
  # Historical Windows line endings are normalized in a temporary copy only.
  sed 's/\r$//' "$root/$script" > "$tmp/$script"
  bash -n "$tmp/$script"
  printf 'PASS syntax: %s\n' "$script"
done
