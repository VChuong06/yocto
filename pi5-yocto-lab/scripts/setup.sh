#!/usr/bin/env bash
set -eo pipefail
repo=$(cd "$(dirname "$0")/.." && pwd)
cd "$repo/.."
[[ ${repo##*/} == pi5-yocto-lab ]] || { echo "Tên repo cần là pi5-yocto-lab"; exit 1; }
for item in poky meta-raspberrypi; do
    url="https://git.yoctoproject.org/$item"
    if [[ $item == meta-raspberrypi ]]; then url=https://github.com/agherzan/meta-raspberrypi.git; fi
    if [[ ! -d $item ]]; then git clone -b scarthgap --single-branch "$url" "$item"; fi
    [[ $(git -C "$item" branch --show-current) == scarthgap ]] || { echo "Kiểm tra branch $item"; exit 1; }
done
source poky/oe-init-build-env build >/dev/null
# Preserve the user's original and stop on a backup conflict.
for name in local bblayers; do
    target="conf/$name.conf"
    example="$repo/conf-examples/$name.conf.example"
    if cmp -s "$example" "$target"; then continue; fi
    if [[ -e $target.before-lab ]]; then
        echo "So sánh $target với $example và merge thủ công"; exit 1
    fi
    cp "$target" "$target.before-lab"
    cp "$example" "$target"
done
bitbake-layers show-layers
