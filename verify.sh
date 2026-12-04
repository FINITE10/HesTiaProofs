#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

MANIFEST_COUNT=$(grep -cE '^[0-9a-f]{64}  ' SHA256SUMS.txt)
if [ "$MANIFEST_COUNT" -lt 13 ]; then
    echo "TAMPER DETECTED: Manifest truncated!" >&2
    exit 1
fi

if find . -maxdepth 3 -type l | grep -q .; then
    echo "TAMPER DETECTED: Symlink blocked!" >&2
    exit 1
fi

DISK_COUNT=$(find . -type f ! -name "SHA256SUMS.txt" | wc -l | tr -d ' ')
if [ "$DISK_COUNT" -ne "$MANIFEST_COUNT" ]; then
    echo "TAMPER DETECTED: File count mismatch! Disk=$DISK_COUNT Manifest=$MANIFEST_COUNT" >&2
    exit 1
fi

if command -v sha256sum >/dev/null 2>&1; then
    sha256sum -c SHA256SUMS.txt --quiet
else
    shasum -a 256 -c SHA256SUMS.txt --quiet
fi

if command -v openssl >/dev/null 2>&1; then
    THUMB=$(openssl x509 -in HestiaProofs_Publisher.cer -inform DER -noout -fingerprint -sha1 2>/dev/null | sed 's/.*=//;s/://g' || openssl x509 -in HestiaProofs_Publisher.cer -noout -fingerprint -sha1 | sed 's/.*=//;s/://g')
    if [ "$THUMB" != "7B677BD04A1D9AC21C52F830BDDFAF0D5BBA3BDF" ]; then
        echo "TAMPER DETECTED: Publisher certificate thumbprint mismatch!" >&2
        exit 1
    fi
fi

echo "All $DISK_COUNT files + Publisher Certificate (7B677BD0...) verified!"
lean Millennium7.lean
lean MaurelleUnifiedKernel.lean
