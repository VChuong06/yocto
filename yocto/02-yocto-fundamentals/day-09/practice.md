# Thực hành · BitBake task

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Xem task của BusyBox và yêu cầu BitBake chạy đến compile.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake -c listtasks busybox
bitbake -c compile busybox
```

**Kết quả mong đợi**  
Chỉ ra ba task và đường dẫn log nếu task chạy.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Chỉ ra ba task và đường dẫn log nếu task chạy. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
