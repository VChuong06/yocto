# Thực hành · GDB cho user space

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · Ubuntu, từ thư mục gốc repo**

Build có symbol và dừng ở main. Cài gdb trên PC nếu thiếu.

```bash
gcc -g -O0 applications/pi-health.c -o /tmp/pi-debug
gdb -batch -ex 'break main' -ex run -ex 'info args' -ex bt --args /tmp/pi-debug 1 1
```

**Kết quả mong đợi**  
Có breakpoint và backtrace chỉ đến file C.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Có breakpoint và backtrace chỉ đến file C. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
