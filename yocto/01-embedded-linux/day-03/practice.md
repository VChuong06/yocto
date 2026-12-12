# Thực hành · System call và lỗi

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · Ubuntu, từ thư mục gốc repo**

Đọc ứng dụng mẫu, chạy chu kỳ một giây rồi ép lỗi đầu vào.

```bash
make -C applications
applications/pi-health 1 3
applications/pi-health 0 1 || echo "exit=$?"
```

**Kết quả mong đợi**  
Có ba mẫu và mã lỗi 2 cho chu kỳ 0.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Có ba mẫu và mã lỗi 2 cho chu kỳ 0. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
