# Yocto Fundamentals · ngày 06–12

[Trang chủ](../README.md) · [Từ khóa](../keywords/02-yocto-fundamentals.md) · [Hướng dẫn build](../roadmap/build.md)

## Mục tiêu

Từ checkout Scarthgap tạo image boot được và hiểu đường đi từ recipe đến package.

```mermaid
flowchart TD
    n0["Layer"] --> n1["BitBake"] --> n2["Task"] --> n3["Package"] --> n4["Image"]
```

## Kiến thức

- [ ] Poky, OE-Core
- [ ] BSP, MACHINE
- [ ] task và signature
- [ ] override
- [ ] staging D

## Bài thực hành

- [06 · Chọn BSP và chuẩn bị host](day-06/README.md) — Làm mục Chuẩn bị trong hướng dẫn build. Lưu SHA và kiểm tra RAM, swap, disk.
- [07 · Build đầu tiên](day-07/README.md) — Hoàn tất cấu hình theo hướng dẫn build, chạy lệnh và quan sát terminal khác. Nếu build kéo dài, ghi task cuối.
- [08 · Deploy và boot](day-08/README.md) — Làm mục Ghi thẻ trong hướng dẫn build. Đăng nhập console Pi rồi đối chiếu ngày 01.
- [09 · BitBake task](day-09/README.md) — Xem task của BusyBox và yêu cầu BitBake chạy đến compile.
- [10 · Biến và override](day-10/README.md) — Đọc giá trị đã expand và truy nguồn một phép gán trong bitbake -e.
- [11 · Layer discovery](day-11/README.md) — Đọc meta-custom/conf/layer.conf và kiểm tra provider của app.
- [12 · Recipe ứng dụng](day-12/README.md) — Đọc recipe pi-health rồi đối chiếu từng lệnh install với pkgdata.

## Sản phẩm

Commit của hai upstream, manifest image, log aarch64 và file trong package.

## Definition of Done

- [ ] Tìm thấy /usr/bin/pi-health và service unit.
- [ ] Có bằng chứng cho từng ngày và ghi rõ bước nào mới chạy trên PC.
- [ ] Một người khác có thể làm lại từ commit và hướng dẫn đã ghi.

## Tham khảo

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/brief-yoctoprojectqs/) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/layers.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap)
