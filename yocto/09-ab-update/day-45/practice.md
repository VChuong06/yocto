# Thực hành · Đóng gói portfolio

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · Ubuntu, từ thư mục gốc repo**

Chạy link checker, xem lịch sử, cập nhật benchmark và viết giới hạn demo.

Xem [runbook A/B](../runbook.md).

```bash
python3 scripts/check-links.py
git log -5 --oneline
git status --short
```

**Kết quả mong đợi**  
README liên kết log thật, bảng đo có đơn vị và ghi rõ các thử nghiệm còn thiếu.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | README liên kết log thật, bảng đo có đơn vị và ghi rõ các thử nghiệm còn thiếu. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
