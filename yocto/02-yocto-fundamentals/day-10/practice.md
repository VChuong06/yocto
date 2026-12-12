# Thực hành · Biến và override

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Đọc giá trị đã expand và truy nguồn một phép gán trong bitbake -e.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake -e core-image-minimal | grep -E '^(MACHINE|OVERRIDES|IMAGE_INSTALL|DISTRO)='
```

**Kết quả mong đợi**  
Ghi MACHINE, distro và một package có trong danh sách.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Ghi MACHINE, distro và một package có trong danh sách. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
