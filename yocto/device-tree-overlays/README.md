# Từ overlay đến /dev/pi_lab

Điều kiện: image bsp-driver-image đã boot được, dùng firmware Pi nạp Device Tree. Overlay chỉ tạo một node ảo ở root. Cấu hình phân vùng FAT phụ thuộc BSP, cần kiểm tra lại với phiên bản [Scarthgap].

**PC Ubuntu** từ root repo, sau khi tắt Pi và cắm thẻ vào PC. Dùng lsblk để tìm mountpoint phân vùng FAT chứa config.txt và overlays/. Nhập đúng đường dẫn đang mount. Đoạn lệnh tạo backup trước khi thêm cấu hình.

```bash
sudo apt install device-tree-compiler
make -C device-tree-overlays
lsblk -o PATH,FSTYPE,LABEL,SIZE,MOUNTPOINTS
read -rp 'Mountpoint FAT của thẻ Pi: ' boot
(
  set -eu
  mountpoint -q "$boot"
  test "$(findmnt -no FSTYPE -T "$boot")" = vfat
  test -d "$boot/overlays"
  test -f "$boot/config.txt"
  sudo cp -n "$boot/config.txt" "$boot/config.txt.before-lab"
  sudo install -m 0644 device-tree-overlays/pi-lab.dtbo "$boot/overlays/"
  if ! grep -qx 'dtoverlay=pi-lab' "$boot/config.txt"; then
    printf '\n[all]\ndtoverlay=pi-lab\n' | sudo tee -a "$boot/config.txt"
  fi
  sync
)
```

Tháo an toàn rồi boot lại. Trên **Pi**:

```sh
tr '\0' '\n' </proc/device-tree/pi-lab/compatible
modprobe pi-lab
ls -l /sys/bus/platform/drivers/pi-lab
read-device /dev/pi_lab
```

Mong đợi training,pi-lab, symlink device và pi-lab ready. Nếu thiếu node, kiểm tra vị trí FAT, overlay_prefix và file DTBO. Nếu node có mặt nhưng chưa bind, so compatible và xem dmesg. Để gỡ thử nghiệm, xóa dòng dtoverlay=pi-lab trên thẻ rồi reboot. Ghi image mới sẽ cần cài lại overlay thủ công. Bài mở rộng là đóng gói DTBO vào boot partition của Wic.

[Raspberry Pi](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [Kernel overlay notes](https://docs.kernel.org/devicetree/overlay-notes.html)
