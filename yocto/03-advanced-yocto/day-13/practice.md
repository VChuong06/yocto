# Thực hành · Append và patch

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Tìm một append do BSP cung cấp. Xem recipe đích. Thử thêm EXTRA_OEMAKE vào append của app sau khi ghi baseline.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake-layers show-appends | head -40
bitbake -e pi-health | grep '^SRC_URI='
```

**Kết quả mong đợi**  
Lưu một cặp recipe và append thực tế, nêu cách nhận ra append không khớp.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Lưu một cặp recipe và append thực tế, nêu cách nhận ra append không khớp. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
