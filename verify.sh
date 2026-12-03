#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
if [ -n "$(find . -type l)" ]; then
  echo "TAMPER DETECTED: Symlink blocked!" >&2; exit 1
fi
expected_count=$(grep -cE '^[0-9a-f]{64}  ' SHA256SUMS.txt)
actual_count=$(find . -type f ! -name 'SHA256SUMS.txt' | wc -l | tr -d ' ')
if [ "$expected_count" -lt 13 ] || [ "$expected_count" -ne "$actual_count" ]; then
  echo "TAMPER DETECTED: Manifest file count mismatch ($expected_count vs $actual_count)!" >&2; exit 1
fi
if command -v sha256sum >/dev/null 2>&1; then
  sha256sum -c SHA256SUMS.txt
else
  shasum -a 256 -c SHA256SUMS.txt
fi
lean Millennium7.lean
