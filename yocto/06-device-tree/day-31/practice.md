# Thực hành · Tạo overlay

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · Ubuntu, từ thư mục gốc repo**

Build DTBO, decompile rồi cài theo hướng dẫn overlay. Sau reboot đối chiếu compatible.

Đối chiếu [hướng dẫn driver](../../device-tree-overlays/README.md).

```bash
make -C device-tree-overlays
dtc -I dtb -O dts device-tree-overlays/pi-lab.dtbo | grep compatible
```

**Kết quả mong đợi**  
PC có DTBO, Pi có node /proc/device-tree/pi-lab sau reboot.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | PC có DTBO, Pi có node /proc/device-tree/pi-lab sau reboot. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
