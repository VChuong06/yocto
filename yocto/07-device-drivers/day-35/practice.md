# Thực hành · Giao tiếp quanh RP1

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**Pi 5 · console của image lab, dùng root khi cần**

Kiểm kê controller I2C, SPI, UART và GPIO hiện có. Ghi bus chưa được bật.

Đối chiếu [hướng dẫn driver](../../device-tree-overlays/README.md).

```sh
ls /sys/bus
ls /sys/class
ls /sys/bus/platform/devices | head -30
```

**Kết quả mong đợi**  
Lưu hai ví dụ controller hoặc bus, cùng giới hạn khi chưa gắn ngoại vi.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Lưu hai ví dụ controller hoặc bus, cùng giới hạn khi chưa gắn ngoại vi. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
