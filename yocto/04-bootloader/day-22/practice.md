# Thực hành · Rootfs và dữ liệu bền vững

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**Pi 5 · console của image lab, dùng root khi cần**

Đối chiếu fstab với mount thật và xác định nơi dữ liệu của app sẽ nằm.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```sh
cat /etc/fstab
findmnt -T /var
findmnt -T /run
findmnt -T /
```

**Kết quả mong đợi**  
Lập bảng mountpoint, source và kỳ vọng sau reboot.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Lập bảng mountpoint, source và kỳ vọng sau reboot. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
