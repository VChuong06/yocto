# Thực hành · Driver binding

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**Pi 5 · console của image lab, dùng root khi cần**

Tìm một platform device đang bind và đọc tên driver.

Đối chiếu [hướng dẫn driver](../../device-tree-overlays/README.md).

```sh
for d in /sys/bus/platform/devices/*; do if [ -L "$d/driver" ]; then echo "$d"; readlink -f "$d/driver"; break; fi; done
```

**Kết quả mong đợi**  
Ghi cặp device và driver thật trên board.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Ghi cặp device và driver thật trên board. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
