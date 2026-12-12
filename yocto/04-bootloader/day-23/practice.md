# Thực hành · Khoanh vùng lỗi boot

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**Pi 5 · console của image lab, dùng root khi cần**

Đọc boot log. Phân loại ba tình huống firmware không đọc thẻ, kernel chờ root và service lỗi.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```sh
dmesg | grep -Ei 'mmc|root|VFS' | tail -20
systemctl --failed --no-pager
```

**Kết quả mong đợi**  
Có bảng triệu chứng, bằng chứng và bước chẩn đoán cho ba lỗi.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Có bảng triệu chứng, bằng chứng và bước chẩn đoán cho ba lỗi. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
