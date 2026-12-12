# Device Tree · ngày 30–31

[Trang chủ](../README.md) · [Từ khóa](../keywords/06-device-tree.md) · [Overlay và driver](../device-tree-overlays/README.md)

## Mục tiêu

Đọc cây runtime và thêm một node thử nghiệm không dùng chân GPIO.

```mermaid
flowchart TD
    n0["DTS"] --> n1["DTBO"] --> n2["Firmware"] --> n3["Live tree"]
```

## Kiến thức

- [ ] DTS và DTB
- [ ] compatible
- [ ] phandle
- [ ] overlay
- [ ] status

## Bài thực hành

- [30 · Đọc Device Tree](day-30/README.md) — Đọc model, compatible và tìm một node có status trong live tree.
- [31 · Tạo overlay](day-31/README.md) — Build DTBO, decompile rồi cài theo hướng dẫn overlay. Sau reboot đối chiếu compatible.

## Sản phẩm

Source overlay, bản decompile và thuộc tính thực tế từ board.

## Definition of Done

- [ ] PC có DTBO, Pi có node /proc/device-tree/pi-lab sau reboot.
- [ ] Có bằng chứng cho từng ngày và ghi rõ bước nào mới chạy trên PC.
- [ ] Một người khác có thể làm lại từ commit và hướng dẫn đã ghi.

## Tham khảo

[docs.kernel.org](https://docs.kernel.org/devicetree/overlay-notes.html) · [www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html)
