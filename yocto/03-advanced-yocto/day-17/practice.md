# Thực hành · SDK và devtool

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Kiểm tra dung lượng, liệt kê task SDK và đọc help trước khi quyết định build SDK.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
df -h .
devtool status
bitbake -c listtasks bsp-lab-image | grep populate_sdk
```

**Kết quả mong đợi**  
Lưu task và đường dẫn deploy dự kiến. Nếu đủ chỗ chạy bitbake -c populate_sdk bsp-lab-image.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Lưu task và đường dẫn deploy dự kiến. Nếu đủ chỗ chạy bitbake -c populate_sdk bsp-lab-image. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
