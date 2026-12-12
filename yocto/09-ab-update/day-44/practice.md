# Thực hành · Fault injection

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**Pi 5 · console của image lab, dùng root khi cần**

Chạy ma trận trong runbook, thu log từ /data của bản thử nghiệm và kiểm tra checksum.

Xem [runbook A/B](../runbook.md).

```sh
findmnt /data
cat /data/boot-*.log
sha256sum -c /data/baseline.sha256
```

**Kết quả mong đợi**  
Có đường lỗi, boot ID khác nhau, root sau rollback và dữ liệu đúng.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Có đường lỗi, boot ID khác nhau, root sau rollback và dữ liệu đúng. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
