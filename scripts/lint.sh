#!/usr/bin/env bash
# Shell lint of this repository's scripts.
set -euo pipefail
cd "$(dirname "$0")/.."
shellcheck scripts/*.sh
