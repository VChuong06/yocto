# Thực hành · Kernel command line

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**Pi 5 · console của image lab, dùng root khi cần**

Tách tham số trên từng dòng rồi so root= với mount thật.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```sh
tr ' ' '\n' </proc/cmdline
findmnt -no SOURCE,FSTYPE /
```

**Kết quả mong đợi**  
Xác định root, kiểu filesystem và console nếu có.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Xác định root, kiểu filesystem và console nếu có. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
