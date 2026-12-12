# Thực hành · Build đầu tiên

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Hoàn tất cấu hình theo hướng dẫn build, chạy lệnh và quan sát terminal khác. Nếu build kéo dài, ghi task cuối.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake-layers show-layers
bitbake core-image-minimal
```

**Kết quả mong đợi**  
Task Summary kết thúc thành công hoặc ghi rõ task lỗi và đánh dấu đang học.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Task Summary kết thúc thành công hoặc ghi rõ task lỗi và đánh dấu đang học. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
