# Thực hành · Kernel memory và context

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · Ubuntu, từ thư mục gốc repo**

Đọc driver mẫu. Theo luồng read từ user space tới simple_read_from_buffer và tìm cách quản lý lifetime.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
grep -nE 'read|probe|misc|devm_' kernel-modules/pi-lab/pi-lab.c
```

**Kết quả mong đợi**  
Vẽ luồng copy dữ liệu và ghi một trường hợp không được sleep.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Vẽ luồng copy dữ liệu và ghi một trường hợp không được sleep. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
