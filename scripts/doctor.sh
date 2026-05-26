#!/usr/bin/env bash
# Diagnose common latr-reference setup issues.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

ok=0
warn=0
fail=0

pass() { echo "  ok   $1"; ok=$((ok + 1)); }
note() { echo "  warn $1"; warn=$((warn + 1)); }
bad()  { echo "  fail $1"; fail=$((fail + 1)); }

echo "==> latr-reference doctor"
echo

echo "Toolchain"
if command -v swift >/dev/null 2>&1; then
  pass "swift $(swift --version | head -1)"
else
  bad "swift not found"
fi

echo
echo "Dependencies"
LATR_KIT="$ROOT/../latr-kit"
if [ -f "$LATR_KIT/Package.swift" ]; then
  pass "latr-kit at $LATR_KIT"
else
  bad "latr-kit missing at $LATR_KIT (expected sibling checkout)"
fi

echo
echo "Configuration"
if [ -f .env ]; then
  pass ".env present"
else
  note ".env missing — run: cp .env.example .env"
fi

if [ -f .env ] && grep -q '^APP_ENV=' .env; then
  pass "APP_ENV set in .env"
else
  note "APP_ENV not set — defaults apply at runtime"
fi

echo
echo "Build"
if swift build -q 2>/dev/null; then
  pass "swift build"
else
  bad "swift build failed — run: bash scripts/check.sh"
fi

echo
echo "Summary: $ok ok, $warn warn, $fail fail"
[ "$fail" -eq 0 ]
