#!/bin/sh
set -eu
ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
BUILD=$(mktemp -d)
trap 'rm -rf "$BUILD"' EXIT
cd "$ROOT"
trim() { awk '{ sub(/ +$/, ""); print }' "$1" > "$1.tmp" && mv "$1.tmp" "$1"; }
cobc -x -free -o "$BUILD/waterbilling" src/WATERBILL.cob
"$BUILD/waterbilling" --help | grep -q '^usage: waterbilling'
if "$BUILD/waterbilling" > "$BUILD/noargs.txt" 2>&1; then exit 1; fi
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
"$BUILD/waterbilling" samples/tariff.dat samples/edge-meters.dat "$BUILD/edge-postings.dat" "$BUILD/edge-exceptions.dat" > "$BUILD/edge-summary.txt"
trim "$BUILD/edge-postings.dat"
trim "$BUILD/edge-exceptions.dat"
[ "$(wc -l < "$BUILD/edge-postings.dat")" -eq 10 ]
[ "$(wc -l < "$BUILD/edge-exceptions.dat")" -eq 4 ]
grep -q '^D0001|DUP_ACCOUNT|' "$BUILD/edge-exceptions.dat"
grep -q '^R0002|NEG_READ|' "$BUILD/edge-exceptions.dat"
grep -q '^X0001|BAD_LEAK|' "$BUILD/edge-exceptions.dat"
grep -q '^|BAD_ACCOUNT|' "$BUILD/edge-exceptions.dat"
grep -q '^billed=10 exceptions=4$' "$BUILD/edge-summary.txt"
awk -F'|' '$1 == "D0002" { ok = ($4 + 0 == 0 && $10 + 0 == 0 && $11 + 0 == -28.50) } END { exit !ok }' "$BUILD/edge-postings.dat"
awk -F'|' '$1 == "D0003" { ok = ($9 + 0 == 78.00 && $11 + 0 == 209.50 && $12 == "LEAK") } END { exit !ok }' "$BUILD/edge-postings.dat"
awk -F'|' '$1 == "D0004" { ok = ($9 + 0 == 250.00) } END { exit !ok }' "$BUILD/edge-postings.dat"
awk -F'|' '$1 == "D0005" { ok = ($9 + 0 == 250.00) } END { exit !ok }' "$BUILD/edge-postings.dat"
awk -F'|' '$1 == "R0001" { ok = ($4 + 0 == 62.00 && $8 + 0 == 298.30 && $11 + 0 == 298.30 && $12 == "ROLLOVER") } END { exit !ok }' "$BUILD/edge-postings.dat"
awk -F'|' '$1 == "R0003" { ok = ($4 + 0 == 120.00 && $9 + 0 == 195.00 && $10 + 0 == 0.15 && $11 + 0 == 426.65 && $12 == "ROLLOVER+LEAK+LATE") } END { exit !ok }' "$BUILD/edge-postings.dat"
awk -F'|' '$1 == "B0001" { ok = ($5 + 0 == 10.00 && $6 + 0 == 15.00 && $7 + 0 == 0 && $8 + 0 == 98.50 && $12 == "OK") } END { exit !ok }' "$BUILD/edge-postings.dat"
awk -F'|' '$1 == "B0002" { ok = ($5 + 0 == 10.00 && $6 + 0 == 0 && $8 + 0 == 40.00) } END { exit !ok }' "$BUILD/edge-postings.dat"
awk -F'|' '$1 == "B0003" { ok = ($5 + 0 == 30.00 && $6 + 0 == 50.00 && $7 + 0 == 0 && $8 + 0 == 329.50) } END { exit !ok }' "$BUILD/edge-postings.dat"
echo "waterbilling 1.0 checks passed"
