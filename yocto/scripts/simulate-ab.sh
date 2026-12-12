#!/usr/bin/env bash
set -euo pipefail
case ${1:-} in
    pass|fail) result=$1 ;;
    *) echo 'Usage: bash scripts/simulate-ab.sh pass|fail' >&2; exit 2 ;;
esac
lab=$(mktemp -d)
trap 'rm -rf "$lab"' EXIT
cd "$lab"
mkdir -p data
echo v1 > data/history
sha256sum data/history > history.sha256
echo A > default
echo B > trial
echo "simulation: default=$(cat default)"
slot=$(cat trial)
rm trial
echo "simulation: trial=$slot"
if [[ $result == pass ]]; then
    echo "$slot" > default
    echo "sample-ok: commit"
else
    echo "sample-missing: reboot"
fi
echo "next boot=$(cat default)"
sha256sum -c history.sha256
