# Thực hành · Debug probe

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**Pi 5 · console của image lab, dùng root khi cần**

So log pi-hello với pi-lab, kiểm tra modalias của device ảo.

```sh
dmesg | grep -E 'pi-hello|pi-lab'
ls -l /sys/bus/platform/drivers/pi-lab
cat /sys/bus/platform/devices/pi-lab/modalias
```

**Kết quả mong đợi**  
Ghi kết quả hoặc tra device path thực trong symlink nếu kernel đặt tên khác.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Ghi kết quả hoặc tra device path thực trong symlink nếu kernel đặt tên khác. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
