# Thực hành · Filesystem và mount

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · Ubuntu, từ thư mục gốc repo**

Tìm phân vùng chứa / và so với /proc, /sys.

```bash
findmnt -T /
findmnt -T /proc
findmnt -T /sys
```

**Kết quả mong đợi**  
Xác định nguồn của / và hai filesystem ảo.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Xác định nguồn của / và hai filesystem ảo. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
