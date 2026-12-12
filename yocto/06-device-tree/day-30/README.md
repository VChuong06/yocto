# Ngày 30 · Đọc Device Tree

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 31](../../06-device-tree/day-31/README.md)

## Mục tiêu

Ghi model, một compatible và path của node.

## Kiến thức

DTB chứa node và property. Chuỗi compatible dùng NUL phân tách nhiều giá trị. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Ghi model, một compatible và path của node.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**Pi 5 · console của image lab, dùng root khi cần**

Đọc model, compatible và tìm một node có status trong live tree.

Đối chiếu [hướng dẫn driver](../../device-tree-overlays/README.md).

```sh
tr '\0' '\n' </proc/device-tree/model
tr '\0' '\n' </proc/device-tree/compatible
find /sys/firmware/devicetree/base -name status | head
```

**Kết quả mong đợi**  
Ghi model, một compatible và path của node.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Node không có status được Linux diễn giải thế nào?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.kernel.org](https://docs.kernel.org/devicetree/overlay-notes.html) · [www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
