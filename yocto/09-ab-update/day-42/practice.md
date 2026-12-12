# Thực hành · Update vào slot rảnh

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · Ubuntu, từ thư mục gốc repo**

Thực hiện mục chuẩn bị trong runbook, thử script mô phỏng trên PC trước.

Xem [runbook A/B](../runbook.md).

```bash
bash scripts/simulate-ab.sh pass
```

**Kết quả mong đợi**  
Mô phỏng giữ B, lab thật ghi được artifact đúng slot khi đủ điều kiện.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Mô phỏng giữ B, lab thật ghi được artifact đúng slot khi đủ điều kiện. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
