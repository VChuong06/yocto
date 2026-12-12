# Thực hành · Boot ROM và EEPROM

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**Pi 5 · console của image lab, dùng root khi cần**

Ghi thông tin bootloader có trong Device Tree và mốc kernel sớm nhất còn giữ.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```sh
ls /proc/device-tree/chosen
dmesg | head -15
```

**Kết quả mong đợi**  
Tách được bằng chứng trước kernel và sau khi kernel chạy.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Tách được bằng chứng trước kernel và sau khi kernel chạy. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
