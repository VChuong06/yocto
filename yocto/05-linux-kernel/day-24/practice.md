# Thực hành · Kiến trúc kernel

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**Pi 5 · console của image lab, dùng root khi cần**

Chọn một dòng trong mỗi file và mô tả subsystem tạo ra nó.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```sh
uname -r
head -5 /proc/meminfo
head -5 /proc/filesystems
head -5 /proc/interrupts
```

**Kết quả mong đợi**  
Ghi kernel release và ba ví dụ gắn với subsystem.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Ghi kernel release và ba ví dụ gắn với subsystem. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
