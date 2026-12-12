# Ngày 02 · Filesystem và mount

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 03](../../01-embedded-linux/day-03/README.md)

## Mục tiêu

Xác định nguồn của / và hai filesystem ảo.

## Kiến thức

Một đường dẫn có thể là mountpoint của filesystem khác. procfs phản ánh trạng thái kernel. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Xác định nguồn của / và hai filesystem ảo.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · Ubuntu, từ thư mục gốc repo**

Tìm phân vùng chứa / và so với /proc, /sys.

```bash
findmnt -T /
findmnt -T /proc
findmnt -T /sys
```

**Kết quả mong đợi**  
Xác định nguồn của / và hai filesystem ảo.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Vì sao /proc/uptime đổi dù bạn không ghi file?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[man7.org](https://man7.org/linux/man-pages/) · [www.freedesktop.org](https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
