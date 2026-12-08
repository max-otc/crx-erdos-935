#!/usr/bin/env bash
# Replays the Erdős 935 conditional release: ./verify.sh
# Steps: fetch Alpöge's statement files; hashes; Mathlib cache; build; kernel check at --trust=0 with axioms; definition tests;
# lake comparator with the Lean kernel and nanoda.
# Run time: about 2.5 min (136-138 s, Apple silicon Mac, Mathlib cache present, 2026-12-08 ET). A first run adds the Mathlib cache download.
# Needs: elan (Lean v4.37.0-rc1 from lean-toolchain), curl, tar, shasum, network for Alpöge's files and the Mathlib cache.
# Linux with bubblewrap runs comparator in its sandbox. Without bwrap (macOS) it runs with
# --inadvisably-no-sandbox, which comparator marks as not trustworthy.
set -euo pipefail
cd "$(dirname "$0")"
echo "1/7 Alpöge's statement files"
./fetch-alpoge.sh
echo "2/7 hashes"
shasum -a 256 -c SHA256SUMS --quiet
echo "3/7 Mathlib cache"
lake exe cache get
echo "4/7 build"
lake build AbcCond.Release935.Challenge AbcCond.Release935.Solution AbcCond.Release935.Tests
echo "5/7 kernel at --trust=0, axioms"
out="$(lake env lean --trust=0 -DwarningAsError=true AbcCond/Release935/Solution.lean)"
echo "$out"
n="$(printf '%s\n' "$out" | grep -c "depends on axioms: \[propext, Classical.choice, Quot.sound\]$" || true)"
[ "$n" = 4 ] || { echo "FAIL: axioms differ from AXIOMS.txt"; exit 1; }
echo "6/7 definition tests"
lake env lean --trust=0 -DwarningAsError=true AbcCond/Release935/Tests.lean
echo "7/7 comparator (Lean kernel and nanoda)"
PATH="$(lean --print-prefix)/bin:$PATH"; export PATH
if command -v bwrap >/dev/null 2>&1; then
  lake comparator --config comparator-nanoda.json
else
  lake comparator --config comparator-nanoda.json --inadvisably-no-sandbox
fi
echo "PASS"
