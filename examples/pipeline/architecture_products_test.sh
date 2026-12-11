#!/usr/bin/env bash
set -euo pipefail

for svg in "$1" "$4"; do
  grep -q '<svg' "$svg"
  grep -q 'DecomposeFn' "$svg"
  grep -q 'ClaimCache' "$svg"
done

png_signature=$(od -An -tx1 -N8 "$2" | tr -d '[:space:]')
[[ "$png_signature" == 89504e470d0a1a0a ]]
[[ "$(head -c 5 "$3")" == %PDF- ]]
