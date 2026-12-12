# Ngày 37 · GDB cho user space

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 38](../../08-debugging/day-38/README.md)

## Mục tiêu

Có breakpoint và backtrace chỉ đến file C.

## Kiến thức

Debug symbol nối địa chỉ lệnh với dòng source. Build -O0 giúp quan sát biến rõ hơn. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Có breakpoint và backtrace chỉ đến file C.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · Ubuntu, từ thư mục gốc repo**

Build có symbol và dừng ở main. Cài gdb trên PC nếu thiếu.

```bash
gcc -g -O0 applications/pi-health.c -o /tmp/pi-debug
gdb -batch -ex 'break main' -ex run -ex 'info args' -ex bt --args /tmp/pi-debug 1 1
```

**Kết quả mong đợi**  
Có breakpoint và backtrace chỉ đến file C.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Khi debug target khác kiến trúc cần thêm thành phần gì?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[sourceware.org](https://sourceware.org/gdb/current/onlinedocs/gdb.html) · [man7.org](https://man7.org/linux/man-pages/)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
