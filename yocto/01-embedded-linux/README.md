# Embedded Linux · ngày 01–05

[Trang chủ](../README.md) · [Từ khóa](../keywords/01-embedded-linux.md) · [Hướng dẫn build](../roadmap/build.md)

## Mục tiêu

Đo trạng thái hệ thống và triển khai một chương trình C có thể quan sát qua journal.

```mermaid
flowchart TD
    n0["procfs"] --> n1["Ứng dụng C"] --> n2["stdout"] --> n3["journal"]
```

## Kiến thức

- [ ] ARM64 và ABI
- [ ] procfs và sysfs
- [ ] file descriptor
- [ ] ELF, linker
- [ ] systemd unit

## Bài thực hành

- [01 · Kiểm kê hệ thống](day-01/README.md) — Ghi lại CPU architecture, kernel và distro. Dự đoán kết quả trên Pi.
- [02 · Filesystem và mount](day-02/README.md) — Tìm phân vùng chứa / và so với /proc, /sys.
- [03 · System call và lỗi](day-03/README.md) — Đọc ứng dụng mẫu, chạy chu kỳ một giây rồi ép lỗi đầu vào.
- [04 · ELF và cross-compilation](day-04/README.md) — Build hai binary khác tên và so Machine trong ELF header. Nếu thiếu, trên PC chạy sudo apt install gcc-aarch64-linux-gnu trước.
- [05 · Service và journal](day-05/README.md) — Chạy ba mẫu bằng transient unit trên PC systemd. Phần tự bật lúc boot kiểm chứng ở ngày 15.

## Sản phẩm

Log có ba mẫu, một lần nhập sai và trạng thái transient unit.

## Definition of Done

- [ ] Xác định ba mẫu và trạng thái kết thúc trong journal.
- [ ] Có bằng chứng cho từng ngày và ghi rõ bước nào mới chạy trên PC.
- [ ] Một người khác có thể làm lại từ commit và hướng dẫn đã ghi.

## Tham khảo

[man7.org](https://man7.org/linux/man-pages/) · [www.freedesktop.org](https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html)
