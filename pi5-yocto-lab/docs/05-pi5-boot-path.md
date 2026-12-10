# 05 · Đường boot Pi 5

## 1. Mục tiêu

Truy ra nguyên nhân theo tầng từ cấp nguồn đến ứng dụng.

## 2. Kiến thức cần hiểu

EEPROM bootloader chọn boot media, đọc cấu hình boot và nạp kernel, Device Tree. Kernel nhận command line, khởi tạo driver, mount root và chạy PID 1. systemd khởi động pi-health.

## 3. Thực hành

**Pi**
~~~sh
tr -d '\0' </proc/device-tree/model; echo
cat /proc/cmdline
findmnt -no SOURCE,FSTYPE /
cat /proc/1/comm
dmesg | grep -Ei 'mmc|mounted root' | tail -20
systemctl status pi-health --no-pager
~~~
Mong đợi Raspberry Pi 5, tham số root=, root filesystem trên thẻ và systemd. Nếu root= dùng PARTUUID, đối chiếu bằng blkid.

| Pi không lên ở tầng nào? | Kiểm tra ở đâu? |
|---|---|
| Chưa thấy firmware đọc thẻ | Nguồn, HDMI, màn hình chẩn đoán bootloader, thẻ boot tốt |
| Firmware đọc thẻ nhưng kernel chưa chạy | **PC** mở phân vùng FAT của thẻ, kiểm tra config.txt, kernel và DTB đúng board |
| Kernel báo chờ root device | So root= với bảng phân vùng, xem log MMC, kiểm tra rootwait |
| Root đã mount, PID 1 lỗi | Kiểm tra init và root filesystem của image |
| Có login, thiếu dịch vụ | systemctl status và journalctl -u pi-health -b |

Cần kiểm tra lại theo phiên bản firmware tại [Raspberry Pi config.txt](https://www.raspberrypi.com/documentation/computers/config_txt.html).

## 4. Checkpoint

- [ ] Đối chiếu được root= với mount thực.
- [ ] Giải thích được vì sao chưa có journal nếu Linux chưa chạy.

## 5. Lỗi thường gặp

cat thuộc tính Device Tree có ký tự lạ → chuỗi có thể kết thúc bằng byte NUL, thuộc tính số có thể là binary.

## 6. Bài tập mở rộng

Lưu command line và boot ID của hai lần boot để đối chiếu.

## 7. Bài kế tiếp

[06-kernel-and-driver](06-kernel-and-driver.md)
