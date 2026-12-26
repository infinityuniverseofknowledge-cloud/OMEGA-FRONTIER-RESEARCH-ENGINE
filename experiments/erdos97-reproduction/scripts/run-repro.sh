#!/usr/bin/env bash
set -uo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SRC="${SOURCE_DIR:-$ROOT/source}"
LOG="${REPRO_LOG_DIR:-$ROOT/repro-logs}"
mkdir -p "$LOG"
EXPECTED_SHA=0e98f5f9bdaf36007e3eb405cbefe2eda778a9b2
: > "$LOG/metadata.txt"
record(){ printf '%s=%s\n' "$1" "$2" | tee -a "$LOG/metadata.txt"; }
run_logged(){
  local name="$1" rc
  shift
  "$@" >"$LOG/$name.log" 2>&1
  rc=$?
  cat "$LOG/$name.log"
  record "${name}_exit_code" "$rc"
  return "$rc"
}
printf 'started_utc=%s\n' "$(date -u +%FT%TZ)" >> "$LOG/metadata.txt"
record expected_sha "$EXPECTED_SHA"
record source_dir "$SRC"
if [[ ! -d "$SRC/.git" ]]; then
  echo 'missing git checkout' | tee "$LOG/preflight.log"
  record result BLOCKED_NO_GIT_CHECKOUT
  exit 20
fi
actual="$(git -C "$SRC" rev-parse HEAD 2>&1)"; rc=$?
printf '%s\n' "$actual" > "$LOG/git-rev-parse.log"
cat "$LOG/git-rev-parse.log"
record git_rev_parse_exit_code "$rc"
record actual_sha "$actual"
if [[ $rc -ne 0 || "$actual" != "$EXPECTED_SHA" ]]; then record result FAIL_WRONG_SHA; exit 21; fi
if [[ ! -f "$SRC/lean-toolchain" || ! -f "$SRC/lake-manifest.json" ]]; then
  echo 'toolchain/manifest missing' | tee "$LOG/preflight.log"
  record result FAIL_MISSING_PIN_FILES
  exit 22
fi
if ! grep -Fxq 'leanprover/lean4:v4.33.1' "$SRC/lean-toolchain"; then
  echo 'unexpected lean-toolchain' | tee "$LOG/preflight.log"
  record result FAIL_TOOLCHAIN_MISMATCH
  exit 23
fi
if ! grep -Fq '0df444a360eaa60ab8c11dca51a86af692955474' "$SRC/lake-manifest.json"; then
  echo 'expected Mathlib revision absent from manifest' | tee "$LOG/preflight.log"
  record result FAIL_MATHLIB_MANIFEST
  exit 24
fi
record toolchain_file "$(cat "$SRC/lean-toolchain")"
record manifest_mathlib_sha 0df444a360eaa60ab8c11dca51a86af692955474
export MATHLIB_CACHE_GET_URL=https://cache.mathlib.org/mathlib4
record MATHLIB_CACHE_GET_URL "$MATHLIB_CACHE_GET_URL"
cd "$SRC" || { record result FAIL_SOURCE_CWD; exit 25; }

run_logged cache lake exe cache get; cache_rc=$?
if [[ $cache_rc -ne 0 ]]; then record result FAIL_CACHE_COMMAND; exit 30; fi
if ! bash "$ROOT/scripts/audit-cache.sh" "$LOG/cache.log" >"$LOG/cache-check.log" 2>&1; then
  cat "$LOG/cache-check.log"
  record result FAIL_CACHE_INCOMPLETE
  exit 30
fi
cat "$LOG/cache-check.log"

run_logged build lake build Erdos9697Complete; build_rc=$?
if [[ $build_rc -ne 0 ]]; then record result FAIL_BUILD; exit 31; fi
run_logged axiom-audit lake env lean Erdos9697Complete.lean; audit_rc=$?
if [[ $audit_rc -ne 0 ]]; then record result FAIL_LEAN_AUDIT_COMMAND; exit 32; fi
if ! bash "$ROOT/scripts/audit-verified.sh" "$LOG/axiom-audit.log" >"$LOG/verified-check.log" 2>&1; then
  cat "$LOG/verified-check.log"
  record result FAIL_AXIOM_VERIFICATION
  exit 33
fi
cat "$LOG/verified-check.log"
record result PASS
record completed_utc "$(date -u +%FT%TZ)"
