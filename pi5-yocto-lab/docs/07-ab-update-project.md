# 07 · Demo rootfs A/B trên Pi 5

## 1. Mục tiêu

Boot A, cài v2 vào B, thử B đúng một lần. Dịch vụ v2 lỗi phải tự kích hoạt reboot về A. Log hai boot và file dữ liệu phải còn trên p4. Bài này dùng microSD và firmware boot trực tiếp của Pi 5. Giữ một thẻ tốt để phục hồi.

## 2. Kiến thức cần hiểu

| Hướng | Phần có sẵn | Việc người tích hợp phải làm |
|---|---|---|
| RAUC | Bundle ký, xác minh, slot và mark-good | Chọn boot backend, thiết lập rootfs/data, health check và reboot policy |
| Mender | Update Artifact, client và quản lý rollout nếu dùng server | Kiểm tra support của integration cho Pi 5 ở phiên bản chọn, cấu hình storage và boot |
| Tự làm với U-Boot | Có thể lập trình boot selection và boot count | Duy trì boot script, backend lưu environment, ghi bền vững, xác thực update và recovery |
| Firmware tryboot của Pi 5 | Chọn cấu hình boot thử một lần | Tự cài rootfs vào slot rảnh, kiểm tra ứng dụng và xử lý kết quả |

Với người mới, làm demo rollback bằng tryboot trước, sau đó tích hợp RAUC để đóng gói và xác minh update. Demo này cập nhật **root filesystem**: kernel, DTB và firmware dùng chung ở p1 nên hai phiên bản phải dùng cùng kernel/module ABI. Quy trình dưới đây thử đường lỗi của dịch vụ sau khi Linux lên. Lỗi xảy ra trước PID 1 cần thiết kế watchdog riêng.

Cần kiểm tra lại hành vi tryboot theo EEPROM tại [Raspberry Pi](https://www.raspberrypi.com/documentation/computers/config_txt.html), [RAUC](https://rauc.readthedocs.io/en/latest/integration.html), [Mender](https://docs.mender.io/) và [U-Boot bootcount](https://docs.u-boot.org/en/latest/api/bootcount.html).

## 3. Thực hành

### Build cả hai phiên bản từ cùng checkout

**PC**
~~~bash
cd ~/yocto-pi5/pi5-yocto-lab
./scripts/build.sh pi-ab-image
./scripts/build.sh pi-ab-bad-image
out=../build/tmp/deploy/images/raspberrypi5
ls -lh "$out"/pi-ab-image*.wic.bz2 "$out"/pi-ab-bad-image*.ext4
lsblk -o NAME,MODEL,SIZE,TRAN,MOUNTPOINTS
read -rp 'File .wic.bz2 của pi-ab-image (A): ' image
read -rp 'Ổ đầu đọc thẻ: ' card
./scripts/flash.sh "$image" "$card"
~~~

Mong đợi p1 FAT boot, p2 ext4 A, p3 ext4 B và p4 ext4 data. Boot A trên Pi. Đăng nhập root. Cắm USB lưu trữ **riêng** vào PC để chuyển artifact, hoặc dùng ổ đã có. Trên PC chép image ext4 đã giải liên kết vào thư mục USB đã mount:

~~~bash
read -rp 'Đường dẫn file pi-ab-bad-image .ext4: ' payload
read -rp 'Mountpoint USB chuyển file: ' usb
mountpoint -q "$usb" && cp -L "$payload" "$usb/v2.ext4"
(cd "$usb" && sha256sum v2.ext4 > v2.sha256)
sync
~~~

Tháo USB an toàn, cắm vào Pi. SHA-256 dùng để phát hiện file hỏng khi chuyển. Để xác thực người phát hành trong bản mở rộng, dùng signed bundle với public key tin cậy của thiết bị.

### Kiểm tra baseline và ghi slot rảnh

**Pi** · Chạy trong shell root riêng. Các phép kiểm tra phải thành công. Nếu shell thoát, xem điều kiện nào chưa đạt trước khi thử lại.

~~~sh
set -eu
findmnt /
findmnt /data
test "$(findmnt -n -o SOURCE /)" = /dev/mmcblk0p2
test "$(findmnt -n -o SOURCE /data)" = /dev/mmcblk0p4
echo "sensor-history-v1" > /data/baseline.txt
sha256sum /data/baseline.txt > /data/baseline.sha256
cat /proc/partitions
mkdir -p /mnt/update
printf 'Phân vùng USB chứa v2.ext4 (ví dụ /dev/sda1): '
read -r transport
mount -o ro "$transport" /mnt/update
(cd /mnt/update && sha256sum -c v2.sha256)
test -b /dev/mmcblk0p3
if findmnt -rn -S /dev/mmcblk0p3 >/dev/null; then exit 1; fi
bytes=$(wc -c </mnt/update/v2.ext4)
capacity=$(( $(cat /sys/class/block/mmcblk0p3/size) * 512 ))
test "$bytes" -gt 0 && test "$bytes" -le "$capacity" || exit 1
dd if=/mnt/update/v2.ext4 of=/dev/mmcblk0p3 bs=4M
sync
umount /mnt/update
~~~

Mong đợi checksum OK. Lệnh dd chỉ dành cho layout đã tạo ở bài này. Trên bản A kiểm tra p1 và chuẩn bị alternate command line. Bài lab giả định Pi boot trực tiếp, không dùng U-Boot hoặc initramfs. Kiểm tra root= và tên cmdline mặc định trước khi bật trial.

~~~sh
findmnt /boot
test "$(findmnt -n -o SOURCE /boot)" = /dev/mmcblk0p1
cd /boot
cat cmdline.txt
grep -q 'root=' cmdline.txt
sed 's@root=[^ ]*@root=/dev/mmcblk0p3@' cmdline.txt > cmdline-b.txt
cp config.txt tryboot.txt
printf '\n[all]\ncmdline=cmdline-b.txt\n' >> tryboot.txt
cat cmdline-b.txt
sync
~~~

### Đo rollback

**PC** · Bấm chạy đồng hồ bấm giờ khi gửi lệnh reboot trên Pi. Dừng khi nhìn thấy mẫu mới của lần boot trở lại A trên console. Ghi rõ thời điểm bắt đầu/kết thúc khi công bố số liệu.

**Pi** · Dùng entry point reboot của systemd để truyền reboot argument cho firmware:
~~~sh
systemctl reboot '0 tryboot'
~~~

Mong đợi B khởi động, dịch vụ lỗi vì chu kỳ 0, health check chờ khoảng 10 giây, lưu journal ra p4 và reboot thường. Firmware trở về config.txt mặc định cho A. Login lại ở A và kiểm tra:

~~~sh
findmnt /
sha256sum -c /data/baseline.sha256
cat /data/boot-*.log
journalctl -b -u pi-health -n 4 --no-pager
~~~

Bằng chứng cần lưu: log p3 có boot ID, thông báo usage và sample-missing; log p2 có boot ID mới và sample-ok; checksum baseline OK. Nếu chỉ thấy log p2 thì chưa chứng minh được rollback.

### Ghi kết quả

README dự án: ghi commit của ba repo, version firmware, bảng phân vùng, checksum v2, số lần thử, số lần tự phục hồi, thời gian từng lần và hai file log tương ứng. Mẫu dòng CV sau khi có số đo: “Built a Yocto-based Raspberry Pi 5 rootfs A/B prototype. Demonstrated automatic recovery from a failed service in [x/y] trials, with [median] s recovery time and verified persistent data integrity.”

## 4. Checkpoint

- [ ] Xác minh đang chạy A trước khi ghi B.
- [ ] Log chứng minh service thất bại ở B và Pi tự trở về A.
- [ ] Dữ liệu cũ qua được sha256sum -c.
- [ ] Ghi lại phạm vi rootfs-only và điều kiện đo thời gian.

## 5. Lỗi thường gặp

| Dấu hiệu | Kiểm tra |
|---|---|
| Luôn vào A | tryboot.txt ở p1, firmware hỗ trợ tryboot, reboot argument, không bật tryboot_a_b=1 trong cấu hình lab này |
| B boot nhưng chưa rollback | Xem systemctl status pi-trial và journalctl -b -u pi-trial. Kiểm tra mount p4 và log của sampler |
| Không tìm thấy root B | Kiểm tra cmdline-b.txt, ext4 payload và kích thước slot. Boot thường để quay về A |
| Chỉ thấy log hiện tại trong journal | Bài lab xuất log sang /data trước reboot; đọc boot-*.log |

## 6. Bài tập mở rộng

1. Tạo v2 tốt, thêm bước commit chỉ sau mẫu hợp lệ. Kiểm thử cả reboot thường sau commit.
2. Thay bước vận chuyển và dd bằng RAUC signed bundle. Đưa gói có chữ ký sai vào test matrix, chứng minh slot đang chạy không đổi.

## 7. Bài kế tiếp

Chạy lại demo, hoàn thành [troubleshooting](troubleshooting.md) của riêng bạn và điền số đo vào README.
