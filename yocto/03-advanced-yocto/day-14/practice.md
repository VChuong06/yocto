# Thực hành · Class và include

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Đọc class systemd trong Poky và tra hàm xử lý service. Tách SUMMARY của app vào file .inc rồi require lại khi thực hành mở rộng.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
find ../poky/meta -name systemd.bbclass
bitbake -e pi-health | grep '^SYSTEMD_' | head -20
```

**Kết quả mong đợi**  
Nối được biến service trong recipe với unit trong package.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Nối được biến service trong recipe với unit trong package. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
