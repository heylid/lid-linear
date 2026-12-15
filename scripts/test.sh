#!/usr/bin/env bash
# Negative tests of scripts/validate.py's checks: each broken copy of the extension must fail
# with the expected message, and the real one must pass.
set -euo pipefail
cd "$(dirname "$0")/.."

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
fail() { echo "FAIL: $*" >&2; exit 1; }

python3 -I scripts/validate.py > /dev/null || fail "the extension itself is invalid"

# case NAME SED_EXPRESSION EXPECTED_MESSAGE: edit a copy of the integration and expect a failure.
case_() {
  local d="$tmp/$1"
  mkdir -p "$d/integrations"
  cp lid-extension.yaml setup.md "$d/"
  sed -E "$2" integrations/linear.yaml > "$d/integrations/linear.yaml"
  if python3 -I scripts/validate.py "$d" > /dev/null 2> "$tmp/err"; then fail "$1: passed"; fi
  grep -qF -- "$3" "$tmp/err" || { cat "$tmp/err" >&2; fail "$1: expected '$3'"; }
}

case_ missing-slot '0,/credential: linear/s//credential: nope/' "which is not a slot"
case_ auth-header '0,/credential: linear/s//credential: linear\n    headers: {Authorization: "Bearer x"}/' "sets Authorization and a credential"
case_ duplicate-name 's/name: readonly/name: mcp/' "duplicate mcp names"
case_ when-unknown-param 's/param: access, equals: read_only/param: nope, equals: read_only/' "unknown parameter nope"
case_ when-bad-value 's/equals: read_only/equals: write_only/' "is not a value of access"
case_ when-not-attachment '0,/scope: attachment/s//scope: instance/' "is not an attachment parameter"
case_ bad-name 's/name: readonly/name: Read-Only/' "mcp"

echo "validate tests passed"

scripts/test-setup-guide.sh
