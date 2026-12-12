# Runbook · thử rollback trên Pi 5

[Luồng quyết định](../diagrams/ab-update.md) · [Mẫu đo](../benchmarks/README.md)

## A. Diễn tập trên PC

```bash
bash scripts/simulate-ab.sh pass
bash scripts/simulate-ab.sh fail
```

Mong đợi nhánh pass chọn B, nhánh fail chọn A. Cả hai có checksum OK. Script chỉ mô phỏng trạng thái bằng file tạm trên PC.

## B. Thực hành trên board với lab A/B hiện có

Dùng bộ [pi5-yocto-lab trong repo của bạn](https://github.com/VChuong06/yocto/tree/main/pi5-yocto-lab) cho bài thực tế. [Hướng dẫn flash và chuẩn bị B](https://github.com/VChuong06/yocto/blob/main/pi5-yocto-lab/docs/07-ab-update-project.md). Checkout này là phụ thuộc cho phần board. Tách terminal, build directory và layer của lab cũ với workspace ~/pi5-work của 40 ngày đầu. Khi clone repo vào thư mục khác, điều chỉnh đường dẫn theo hướng dẫn của lab cũ.

1. **PC** · Xác nhận đúng revision và kiểm tra có các recipe pi-ab-image, pi-ab-bad-image cùng file pi-lab-ab.wks. Dùng setup của lab cũ trong workspace riêng. Nếu tên thay đổi, đối chiếu revision trước khi flash.
2. **PC** · Build A và bản B lỗi theo lab. Giữ nguyên kernel và modules ABI. Ghi Wic A vào thẻ thử riêng, chuyển B dạng rootfs ext4 qua USB. So lại bảng phân vùng trên Pi trước khi ghi vào slot rảnh.
3. **Pi** · Xác nhận p1 là FAT dùng chung, p2 là A hiện chạy, p3 rảnh và đủ lớn, p4 đã mount tại /data. Thẻ đơn từ ngày 29 cần thay bằng thẻ A/B. Ghi file mẫu, hash và lưu log khởi điểm.

```sh
findmnt /
findmnt /data
cat /proc/partitions
cat /proc/cmdline
cat /proc/sys/kernel/random/boot_id
```

4. **Pi** · Thực hiện các bước ghi B và đặt tryboot.txt trong bài 07 của lab cũ. Kiểm tra p1 có config.txt mặc định trỏ về A, alternate cmdline trỏ p3, systemd service kiểm tra mẫu phải chạy cả khi app lỗi. Đọc lại file trước khi reboot. Cách tryboot phụ thuộc EEPROM, **cần kiểm tra lại với phiên bản [Scarthgap]** và [firmware Pi](https://www.raspberrypi.com/documentation/computers/config_txt.html). Bài này dùng chung boot partition, phân biệt với cơ chế chọn hai boot partition bằng tryboot_a_b.
5. **Pi** · Ghi thời điểm bắt đầu trên đồng hồ ngoài, chạy lệnh trial từ A khi đã chuẩn bị xong. Với reboot argument cần kiểm tra phiên bản systemd trên board.

```sh
systemctl reboot '0 tryboot'
```

6. B lỗi có chu kỳ 0. Health check phải thấy thiếu mẫu của boot hiện tại, ghi lý do lên p4, sync và yêu cầu reboot thường. Sau khi A trở lại, chốt thời gian lúc thấy mẫu đầu tiên. Ghi rõ độ trễ do đăng nhập nếu đo thủ công. Thu bằng chứng trên **Pi**:

```sh
findmnt /
cat /data/boot-*.log
sha256sum -c /data/baseline.sha256
journalctl -b -u pi-health -n 5 --no-pager
```

| Kịch bản | Kết quả cần thấy | Trạng thái ban đầu |
|---|---|---|
| A ổn định | Mẫu hợp lệ trên p2 | Chưa thử |
| B lỗi dịch vụ | Boot ID B trên p3, sample-missing | Chưa thử |
| Quay về A | Boot ID mới trên p2, sample-ok, checksum OK | Chưa thử |
| B tốt | Xác nhận slot tốt và reboot thường giữ B | Mở rộng, cần triển khai commit trên board |

Nếu chỉ thấy A, kết quả là chưa đủ bằng chứng. Nếu B treo trước PID 1, thử boot thường từ thẻ dự phòng và phân tích log console. Cơ chế phục hồi lỗi sớm cần watchdog độc lập. Một phép thử A/B dùng chung kernel chưa kiểm chứng cập nhật kernel. Khi chuyển sang [RAUC](https://rauc.readthedocs.io/en/latest/integration.html), bổ sung xác minh chữ ký và boot backend phù hợp.

Mẫu CV sau khi có log thật: “Built a Raspberry Pi 5 rootfs A/B prototype with Yocto. Verified automatic rollback after a service failure in [x/y] trials, with [median] seconds to recovery and a matching persistent-data checksum.”
