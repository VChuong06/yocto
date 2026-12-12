# Ngày 40 · Thời gian boot

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 41](../../09-ab-update/day-41/README.md)

## Mục tiêu

Có ba boot ID và ba timestamp với cùng mốc chuẩn.

## Kiến thức

Mốc kernel bắt đầu và thời điểm app sẵn sàng đo hai khoảng khác nhau. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Có ba boot ID và ba timestamp với cùng mốc chuẩn.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**Pi 5 · console của image lab, dùng root khi cần**

Lấy timestamp monotonic của mẫu đầu. Lặp ba lần boot ở cùng cấu hình.

```sh
journalctl -b -u pi-health -o short-monotonic --no-pager | head -12
cat /proc/sys/kernel/random/boot_id
```

**Kết quả mong đợi**  
Có ba boot ID và ba timestamp với cùng mốc chuẩn.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Firmware có được tính trong phép đo journal này không?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[sourceware.org](https://sourceware.org/gdb/current/onlinedocs/gdb.html) · [man7.org](https://man7.org/linux/man-pages/)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
