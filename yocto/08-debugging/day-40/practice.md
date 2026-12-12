# Thực hành · Thời gian boot

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**Pi 5 · console của image lab, dùng root khi cần**

Lấy timestamp monotonic của mẫu đầu. Lặp ba lần boot ở cùng cấu hình.

```sh
journalctl -b -u pi-health -o short-monotonic --no-pager | head -12
cat /proc/sys/kernel/random/boot_id
```

**Kết quả mong đợi**  
Có ba boot ID và ba timestamp với cùng mốc chuẩn.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Có ba boot ID và ba timestamp với cùng mốc chuẩn. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
