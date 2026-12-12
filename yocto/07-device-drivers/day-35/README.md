# Ngày 35 · Giao tiếp quanh RP1

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 36](../../07-device-drivers/day-36/README.md)

## Mục tiêu

Lưu hai ví dụ controller hoặc bus, cùng giới hạn khi chưa gắn ngoại vi.

## Kiến thức

Controller, bus và peripheral có thể xuất hiện ở các vị trí khác nhau trong sysfs. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Lưu hai ví dụ controller hoặc bus, cùng giới hạn khi chưa gắn ngoại vi.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**Pi 5 · console của image lab, dùng root khi cần**

Kiểm kê controller I2C, SPI, UART và GPIO hiện có. Ghi bus chưa được bật.

Đối chiếu [hướng dẫn driver](../../device-tree-overlays/README.md).

```sh
ls /sys/bus
ls /sys/class
ls /sys/bus/platform/devices | head -30
```

**Kết quả mong đợi**  
Lưu hai ví dụ controller hoặc bus, cùng giới hạn khi chưa gắn ngoại vi.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Có controller đồng nghĩa đã phát hiện sensor chưa?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.kernel.org](https://docs.kernel.org/driver-api/driver-model/binding.html) · [docs.kernel.org](https://docs.kernel.org/kbuild/modules.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
