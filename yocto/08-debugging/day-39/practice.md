# Thực hành · Benchmark RAM

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**Pi 5 · console của image lab, dùng root khi cần**

Dừng thay đổi cấu hình, lấy năm mẫu và ghi điều kiện vào benchmarks.

```sh
pi-health 2 5
cat /proc/loadavg
```

**Kết quả mong đợi**  
Có năm giá trị, đơn vị KiB và median tính từ chuỗi đã sắp tăng.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Có năm giá trị, đơn vị KiB và median tính từ chuỗi đã sắp tăng. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
