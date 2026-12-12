# Ngày 39 · Benchmark RAM

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 40](../../08-debugging/day-40/README.md)

## Mục tiêu

Có năm giá trị, đơn vị KiB và median tính từ chuỗi đã sắp tăng.

## Kiến thức

MemAvailable là ước lượng tại thời điểm lấy mẫu. So sánh cần cùng workload. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Có năm giá trị, đơn vị KiB và median tính từ chuỗi đã sắp tăng.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**Pi 5 · console của image lab, dùng root khi cần**

Dừng thay đổi cấu hình, lấy năm mẫu và ghi điều kiện vào benchmarks.

```sh
pi-health 2 5
cat /proc/loadavg
```

**Kết quả mong đợi**  
Có năm giá trị, đơn vị KiB và median tính từ chuỗi đã sắp tăng.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Vì sao boot vừa xong có thể lệch so với sau 60 giây?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[sourceware.org](https://sourceware.org/gdb/current/onlinedocs/gdb.html) · [man7.org](https://man7.org/linux/man-pages/)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
