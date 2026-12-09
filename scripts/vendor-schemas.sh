#!/usr/bin/env bash
# Re-vendor the JSON Schemas from heylid/lid-profiles (private) at a ref:
#   LID_PROFILES_REF=main scripts/vendor-schemas.sh
# Needs the gh CLI signed in with read access to heylid/lid-profiles. Then name the commit in
# schemas/README.md.
set -euo pipefail
cd "$(dirname "$0")/.."
ref=${LID_PROFILES_REF:-main}
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
for f in extension.json integration.json; do
  gh api -H "Accept: application/vnd.github.raw" "repos/heylid/lid-profiles/contents/schemas/$f?ref=$ref" > "$tmp/$f"
done
mv "$tmp/extension.json" "$tmp/integration.json" schemas/
gh api "repos/heylid/lid-profiles/commits/$ref" -q .sha
