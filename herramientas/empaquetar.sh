#!/usr/bin/env bash
# Builds the installable zip of MAGEN Mail into instalador/ (or the folder given as $1).
set -euo pipefail
ROOT=$(cd "$(dirname "$0")/.." && pwd)
OUT=${1:-$ROOT/instalador}
mkdir -p "$OUT"
v=$(grep -m1 "^ \* Version:" "$ROOT/magen-mail/magen-mail.php" | awk '{print $3}')
for f in "$ROOT"/magen-mail/*.php "$ROOT"/magen-mail/includes/*.php; do php -l "$f" >/dev/null; done
rm -f "$OUT/magen-mail.zip"
(cd "$ROOT" && zip -qr "$OUT/magen-mail.zip" magen-mail -x '*.DS_Store')
echo "$OUT/magen-mail.zip ($v)"
