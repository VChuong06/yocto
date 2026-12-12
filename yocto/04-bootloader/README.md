# Bootloader · ngày 19–23

[Trang chủ](../README.md) · [Từ khóa](../keywords/04-bootloader.md) · [Hướng dẫn build](../roadmap/build.md)

## Mục tiêu

Dựa vào log để tìm điểm dừng trong chuỗi boot của Pi 5.

```mermaid
flowchart TD
    n0["Boot ROM"] --> n1["EEPROM"] --> n2["Firmware"] --> n3["Kernel"] --> n4["PID 1"]
```

## Kiến thức

- [ ] EEPROM
- [ ] config.txt
- [ ] cmdline.txt
- [ ] DTB
- [ ] U-Boot và provider
- [ ] rootfs

## Bài thực hành

- [19 · Boot ROM và EEPROM](day-19/README.md) — Ghi thông tin bootloader có trong Device Tree và mốc kernel sớm nhất còn giữ.
- [20 · Kernel command line](day-20/README.md) — Tách tham số trên từng dòng rồi so root= với mount thật.
- [21 · U-Boot và Pi 5](day-21/README.md) — Làm checklist xác minh U-Boot trong hướng dẫn build. Ghi provider, version, machine override và bằng chứng hỗ trợ.
- [22 · Rootfs và dữ liệu bền vững](day-22/README.md) — Đối chiếu fstab với mount thật và xác định nơi dữ liệu của app sẽ nằm.
- [23 · Khoanh vùng lỗi boot](day-23/README.md) — Đọc boot log. Phân loại ba tình huống firmware không đọc thẻ, kernel chờ root và service lỗi.

## Sản phẩm

Một bảng nối từng bước boot với bằng chứng và nguồn log.

## Definition of Done

- [ ] Có bảng triệu chứng, bằng chứng và bước chẩn đoán cho ba lỗi.
- [ ] Có bằng chứng cho từng ngày và ghi rõ bước nào mới chạy trên PC.
- [ ] Một người khác có thể làm lại từ commit và hướng dẫn đã ghi.

## Tham khảo

[www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [docs.u-boot.org](https://docs.u-boot.org/en/latest/board/broadcom/raspberrypi.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap)
