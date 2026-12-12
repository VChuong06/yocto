# Thực hành · Kiểm kê hệ thống

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../../01-embedded-linux/README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · Ubuntu, từ thư mục gốc repo**

Ghi lại CPU architecture, kernel và distro. Dự đoán kết quả trên Pi.

```bash
uname -m
uname -r
cat /etc/os-release
```

**Kết quả mong đợi**  
Lưu được ba thông tin và dự đoán aarch64 trên Pi.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Lưu được ba thông tin và dự đoán aarch64 trên Pi. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
