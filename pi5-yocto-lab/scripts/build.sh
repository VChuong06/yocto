#!/usr/bin/env bash
set -eo pipefail
repo=$(cd "$(dirname "$0")/.." && pwd)
target=${1:-pi-health-image}
cd "$repo/.."
source poky/oe-init-build-env build >/dev/null
bitbake "$target"
