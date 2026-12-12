# Advanced Yocto · ngày 13–18

[Trang chủ](../README.md) · [Từ khóa](../keywords/03-advanced-yocto.md) · [Hướng dẫn build](../roadmap/build.md)

## Mục tiêu

Quản lý thay đổi trong layer riêng để tái tạo image từ source.

```mermaid
flowchart TD
    n0["Metadata"] --> n1["Build"] --> n2["Rootfs"] --> n3["Wic"]
```

## Kiến thức

- [ ] bbappend và patch
- [ ] class và include
- [ ] distro policy
- [ ] SDK
- [ ] Wic

## Bài thực hành

- [13 · Append và patch](day-13/README.md) — Tìm một append do BSP cung cấp. Xem recipe đích. Thử thêm EXTRA_OEMAKE vào append của app sau khi ghi baseline.
- [14 · Class và include](day-14/README.md) — Đọc class systemd trong Poky và tra hàm xử lý service. Tách SUMMARY của app vào file .inc rồi require lại khi thực hành mở rộng.
- [15 · Image riêng](day-15/README.md) — Build bsp-lab-image trên PC rồi ghi thẻ theo hướng dẫn. Kiểm tra first boot trực tiếp trên Pi.
- [16 · Distro policy](day-16/README.md) — Đọc cấu hình poky và tìm nơi khai báo INIT_MANAGER. Phác thảo một .conf có require conf/distro/poky.conf.
- [17 · SDK và devtool](day-17/README.md) — Kiểm tra dung lượng, liệt kê task SDK và đọc help trước khi quyết định build SDK.
- [18 · Wic và partition](day-18/README.md) — Tìm file WKS đang được chọn rồi đối chiếu từng part với thẻ đã boot.

## Sản phẩm

Image có app, service và bản ghi cấu hình kèm sơ đồ phân vùng.

## Definition of Done

- [ ] Vẽ đúng thứ tự phân vùng và ghi loại filesystem.
- [ ] Có bằng chứng cho từng ngày và ghi rõ bước nào mới chạy trên PC.
- [ ] Một người khác có thể làm lại từ commit và hướng dẫn đã ghi.

## Tham khảo

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/wic.html)
