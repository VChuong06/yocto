#!/usr/bin/env bash
# Run on PC. Accept only removable disks or USB disks, with no mounted children.
set -euo pipefail
[[ $# == 2 ]] || { echo "Usage: flash.sh IMAGE.wic[.bz2] /dev/DEVICE"; exit 2; }
img=$(realpath -e "$1")
dev=$(realpath -e "$2")
[[ -f $img && -s $img && -b $dev && $(lsblk -dnro TYPE "$dev") == disk ]]
[[ $(lsblk -dnro RM "$dev") == 1 || $(lsblk -dnro TRAN "$dev") == usb ]] || { echo "Chỉ dùng đầu đọc USB hoặc removable"; exit 1; }
case "$img" in
    *.wic.bz2) bzip2 -t "$img";;
    *.wic) ;;
    *) echo "Cần file .wic hoặc .wic.bz2"; exit 1;;
esac
lsblk -o NAME,MODEL,SIZE,TRAN,MOUNTPOINTS "$dev"
if [[ -n $(lsblk -nrpo MOUNTPOINTS "$dev" | tr -d '[:space:]') ]]; then
    echo "Ổ hoặc phân vùng đang sử dụng. Kiểm tra mount/swap."; exit 1
fi
echo "Toàn bộ dữ liệu trên $dev sẽ bị ghi đè."
read -r -p "Nhập nguyên văn ERASE $dev : " confirm
[[ $confirm == "ERASE $dev" ]] || { echo "Đã hủy"; exit 1; }
if [[ $img == *.bz2 ]]; then
    bzcat "$img" | sudo dd of="$dev" bs=4M conv=fsync status=progress
else
    sudo dd if="$img" of="$dev" bs=4M conv=fsync status=progress
fi
sync
