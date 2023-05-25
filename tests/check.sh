#!/bin/sh
set -eu
ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
BUILD=$(mktemp -d)
trap 'rm -rf "$BUILD"' EXIT
cd "$ROOT"
trim() { awk '{ sub(/ +$/, ""); print }' "$1" > "$1.tmp" && mv "$1.tmp" "$1"; }
cobc -x -free -o "$BUILD/waterbilling" src/WATERBILL.cob
"$BUILD/waterbilling" samples/tariff.dat samples/meters.dat "$BUILD/postings.dat" "$BUILD/exceptions.dat" > "$BUILD/summary.txt"
trim "$BUILD/postings.dat"
trim "$BUILD/exceptions.dat"
[ "$(wc -l < "$BUILD/postings.dat")" -eq 4 ]
[ "$(wc -l < "$BUILD/exceptions.dat")" -eq 3 ]
awk -F'|' '$1 == "C0001" { ok = ($2 == "R" && $3 == 30 && $4 + 0 == 28 && $8 + 0 == 114.70 && $9 + 0 == 0 && $10 + 0 == 2.18 && $11 + 0 == 262.08 && $12 == "LATE") } END { exit !ok }' "$BUILD/postings.dat"
awk -F'|' '$1 == "C0002" { ok = ($3 == 28 && $4 + 0 == 21 && $8 + 0 == 82.83 && $9 + 0 == 4.56 && $11 + 0 == 78.27 && $12 == "LEAK") } END { exit !ok }' "$BUILD/postings.dat"
awk -F'|' '$1 == "C0005" { ok = ($9 + 0 == 0 && $12 == "OK" && $11 + 0 == 79.00) } END { exit !ok }' "$BUILD/postings.dat"
awk -F'|' '$1 == "C0007" { ok = ($2 == "C" && $8 + 0 == 86.00 && $10 + 0 == 0 && $11 + 0 == 586.00) } END { exit !ok }' "$BUILD/postings.dat"
grep -q '^C0003|NEG_READ|' "$BUILD/exceptions.dat"
grep -q '^C0004|NO_TARIFF|' "$BUILD/exceptions.dat"
grep -q '^C0006|BAD_DAYS|' "$BUILD/exceptions.dat"
grep -q '^billed=4 exceptions=3$' "$BUILD/summary.txt"
awk -F'=' '/^total_due=/ { if ($2 + 0 == 1005.35) ok = 1 } END { exit !ok }' "$BUILD/summary.txt"
echo "waterbilling baseline checks passed"
