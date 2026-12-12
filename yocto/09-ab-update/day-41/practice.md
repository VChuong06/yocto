# Thực hành · Thiết kế slot

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**Pi 5 · console của image lab, dùng root khi cần**

Đọc runbook A/B, vẽ layout và kiểm tra thiết bị hiện tại trước khi tạo image thử nghiệm.

Xem [runbook A/B](../runbook.md).

```sh
findmnt /
cat /proc/partitions
cat /proc/cmdline
```

**Kết quả mong đợi**  
Có sơ đồ p1 đến p4, điều kiện rollback và kế hoạch phục hồi bằng thẻ tốt.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Có sơ đồ p1 đến p4, điều kiện rollback và kế hoạch phục hồi bằng thẻ tốt. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
