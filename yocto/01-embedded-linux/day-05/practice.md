# Thực hành · Service và journal

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · Ubuntu, từ thư mục gốc repo**

Chạy ba mẫu bằng transient unit trên PC systemd. Phần tự bật lúc boot kiểm chứng ở ngày 15.

```bash
make -C applications
unit="lab-$(date +%s)"
sudo systemd-run --unit="$unit" --wait "$PWD/applications/pi-health" 1 3
sudo journalctl -u "$unit" -n 10 --no-pager
```

**Kết quả mong đợi**  
Xác định ba mẫu và trạng thái kết thúc trong journal.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Xác định ba mẫu và trạng thái kết thúc trong journal. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
