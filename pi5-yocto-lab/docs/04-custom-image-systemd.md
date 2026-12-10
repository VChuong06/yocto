# 04 · Image có systemd service

## 1. Mục tiêu

Ghi một thẻ mới rồi quan sát app tự chạy ngay lần đầu.

## 2. Kiến thức cần hiểu

Image recipe chọn package. Class systemd trong app recipe xử lý enable unit. INIT_MANAGER áp dụng ở distro configuration để cả image dùng cùng init system.

## 3. Thực hành

**PC**
~~~bash
cd ~/yocto-pi5/pi5-yocto-lab
./scripts/build.sh pi-health-image
ls ../build/tmp/deploy/images/raspberrypi5/pi-health-image*.wic.bz2
read -rp 'Đường dẫn image vừa build: ' image
read -rp 'Ổ thẻ đã đối chiếu bằng lsblk: ' card
./scripts/flash.sh "$image" "$card"
~~~
Boot Pi với thẻ vừa ghi. **Pi**
~~~sh
cat /proc/1/comm
systemctl is-enabled pi-health
systemctl status pi-health --no-pager
journalctl -u pi-health -b -n 5 --no-pager
~~~
Mong đợi systemd, enabled, active (running) và mẫu uptime/RAM.

## 4. Checkpoint

- [ ] Ghi image mới và boot được.
- [ ] Đã thấy mẫu đầu mà chưa chép app thủ công.

## 5. Lỗi thường gặp

Unit not found → kiểm tra tên image đã flash và package ở bài 03. Restart loop → xem journal và chạy /usr/bin/pi-health 1 trực tiếp.

## 6. Bài tập mở rộng

Gửi SIGKILL cho main process bằng systemctl kill -s SIGKILL pi-health rồi xem log khởi động lại.

## 7. Bài kế tiếp

[05-pi5-boot-path](05-pi5-boot-path.md)
