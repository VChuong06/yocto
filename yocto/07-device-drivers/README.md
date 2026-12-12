# Device Drivers · ngày 32–36

[Trang chủ](../README.md) · [Từ khóa](../keywords/07-device-drivers.md) · [Overlay và driver](../device-tree-overlays/README.md)

## Mục tiêu

Dùng platform driver nhận node ảo và cung cấp character device cho user space.

```mermaid
flowchart TD
    n0["Device"] --> n1["Match"] --> n2["Probe"] --> n3["Misc device"] --> n4["Ứng dụng"]
```

## Kiến thức

- [ ] bus
- [ ] match và probe
- [ ] miscdevice
- [ ] file_operations
- [ ] sysfs
- [ ] RP1

## Bài thực hành

- [32 · Driver binding](day-32/README.md) — Tìm một platform device đang bind và đọc tên driver.
- [33 · Character device](day-33/README.md) — Theo dõi read callback và thử app C với file mô phỏng trước khi dùng device thật.
- [34 · Platform driver](day-34/README.md) — Dùng driver image và overlay ngày 31. Nạp module và đọc device.
- [35 · Giao tiếp quanh RP1](day-35/README.md) — Kiểm kê controller I2C, SPI, UART và GPIO hiện có. Ghi bus chưa được bật.
- [36 · Tích hợp toàn bộ đường đọc](day-36/README.md) — Reboot, xác minh node vẫn tồn tại rồi chạy binary trong image.

## Sản phẩm

Bằng chứng probe, symlink driver và kết quả đọc /dev/pi_lab.

## Definition of Done

- [ ] Có bằng chứng từ DT, binding và application trong cùng boot.
- [ ] Có bằng chứng cho từng ngày và ghi rõ bước nào mới chạy trên PC.
- [ ] Một người khác có thể làm lại từ commit và hướng dẫn đã ghi.

## Tham khảo

[docs.kernel.org](https://docs.kernel.org/driver-api/driver-model/binding.html) · [docs.kernel.org](https://docs.kernel.org/kbuild/modules.html)
