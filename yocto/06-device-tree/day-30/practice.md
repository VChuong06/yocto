# Thực hành · Đọc Device Tree

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**Pi 5 · console của image lab, dùng root khi cần**

Đọc model, compatible và tìm một node có status trong live tree.

Đối chiếu [hướng dẫn driver](../../device-tree-overlays/README.md).

```sh
tr '\0' '\n' </proc/device-tree/model
tr '\0' '\n' </proc/device-tree/compatible
find /sys/firmware/devicetree/base -name status | head
```

**Kết quả mong đợi**  
Ghi model, một compatible và path của node.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Ghi model, một compatible và path của node. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
