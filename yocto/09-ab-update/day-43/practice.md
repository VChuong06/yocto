# Thực hành · Kiểm tra ứng dụng và rollback

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · Ubuntu, từ thư mục gốc repo**

Thực hiện nhánh lỗi trong runbook. So sánh trace mô phỏng dưới đây với log board.

Xem [runbook A/B](../runbook.md).

```bash
bash scripts/simulate-ab.sh fail
```

**Kết quả mong đợi**  
Mô phỏng trở về A. Chỉ đánh dấu board đạt khi có log boot B và boot A sau đó.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Mô phỏng trở về A. Chỉ đánh dấu board đạt khi có log boot B và boot A sau đó. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
