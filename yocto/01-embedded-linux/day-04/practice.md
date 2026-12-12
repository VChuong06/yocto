# Thực hành · ELF và cross-compilation

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · Ubuntu, từ thư mục gốc repo**

Build hai binary khác tên và so Machine trong ELF header. Nếu thiếu, trên PC chạy sudo apt install gcc-aarch64-linux-gnu trước.

```bash
make -C applications
aarch64-linux-gnu-gcc -O2 applications/pi-health.c -o /tmp/pi-health-arm64
readelf -h applications/pi-health /tmp/pi-health-arm64 | grep Machine
```

**Kết quả mong đợi**  
Ghi được x86-64 và AArch64 trên PC x86_64.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Ghi được x86-64 và AArch64 trên PC x86_64. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
