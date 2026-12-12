# Thực hành · Deploy và boot

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**Pi 5 · console của image lab, dùng root khi cần**

Làm mục Ghi thẻ trong hướng dẫn build. Đăng nhập console Pi rồi đối chiếu ngày 01.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```sh
uname -m
findmnt /
cat /etc/os-release
```

**Kết quả mong đợi**  
aarch64 và xác định được source của root filesystem.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | aarch64 và xác định được source của root filesystem. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
